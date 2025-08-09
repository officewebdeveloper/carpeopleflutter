import functions = require("firebase-functions");
import {getFirestore, FieldValue} from "firebase-admin/firestore";
const db = getFirestore();
export const handler = functions
    .region("europe-central2")
    .firestore.document("MessageDeleteRequests/{Request}")
    .onCreate(async (snap, context) => {
      console.log("------------Start deleting messages------------");

      const messagesCol = "Messages";

      const request = snap.data();
      const chatRoomId = request.ChatRoomId;
      const userId = request.UserId;

      const messagesRef = db
          .collection(messagesCol)
          .orderBy("CreatedAt", "desc")
          .where("AccessibleByUsers", "array-contains", userId)
          .where("ChatRoomId", "==", chatRoomId)
          .limit(499);

      console.log(`Getting user ${userId} messages in chat room ${chatRoomId}`);

      let hasNewData = true;
      let deletedMessagesCount = 0;

      while (hasNewData) {
        const messages = await messagesRef.get();
        if (messages.docs.length > 0) {
          if (messages.docs.length < 499) {
            hasNewData = false;
          }

          const batch = db.batch();


          messages.docs.forEach((message) => {
            batch.update(message.ref, {
              AccessibleByUsers: FieldValue.arrayRemove(userId),
            });
          });

          await batch.commit();
          deletedMessagesCount += messages.docs.length;
        } else {
          hasNewData = false;
        }
      }

      // Update request status to done
      snap.ref.update({
        IsDone: true,
        UpdatedAt: FieldValue.serverTimestamp(),
        DeletedMessagesCount: deletedMessagesCount,
      });

      return null;
    });
