import functions = require("firebase-functions");
import admin = require("firebase-admin");
admin.initializeApp();
export const handler = functions
  .runWith({
    minInstances: 1,
  })
  .region("europe-central2")
  .firestore.document("Messages/{Message}")
  .onCreate((snap, context) => {
    console.log(
      "----------------Start sending notification--------------------"
    );

    const users = "Users";
    const colPrivate = "Private";
    const fcmTokensDoc = "FcmTokens";
    const messages = "Messages";

    const message = snap.data();
    const messageId = snap.id;

    const senderId = message.SenderId;
    const receiverId = message.ReceiverId;
    const contentMessage = message.Message;

    const msgRef = admin.firestore().collection(messages).doc(messageId);

    msgRef.get().then((msg) => {
      if (msg.data()!.IsSeen === false) {
        const receiverRef = admin
          .firestore()
          .collection(users)
          .doc(receiverId)
          .collection(colPrivate)
          .doc(fcmTokensDoc);

        // Get push token user to (receive)
        console.log(`Getting user ${receiverId} tokens`);
        receiverRef
          .get()
          .then((receiverUser) => {
            const tokensNotEmpty = receiverUser.data()!.FcmTokens.length > 0;
            if (receiverUser.data()!.FcmTokens && tokensNotEmpty) {
              // Get info user from (sent)
              admin
                .firestore()
                .collection(users)
                .doc(senderId)
                .get()
                .then((senderUser) => {
                  const payload = {
                    notification: {
                      title: getMessageTitle(senderUser.data()!.UserName),
                      body: contentMessage,
                      badge: "1",
                      sound: "default",
                    },
                    data: {
                      mode: "chat",
                      UserName: senderUser.data()!.UserName,
                      UserProfileImage: senderUser.data()!.UserProfileImage,
                      UserId: senderId,
                      UserBackendId: senderUser.data()!.UserBackendId,
                    },
                  };

                  const tokens = receiverUser.data()!.FcmTokens;

                  sendNotifications(messageId, payload, tokens, receiverRef);
                })
                .catch((error) => {
                  console.log("Error getting document:", error);
                });
            } else {
              console.log("Can not find pushToken target user");
            }
          })
          .catch((error) => {
            console.log("Error getting document:", error);
          });
      }
    });
    return null;
  });

/**
 * Get message based on userName.
 * @param {string} userName of user.
 * @return {string} The message.
 */
function getMessageTitle(userName: string): string {
  return `You have a new message from "${userName}"`;
}

/**
 * Send notification.
 * @param {string} messageId id of message
 * @param {any} payload payload of notification
 * @param {string[]} tokens fcm tokens
 * @param {any} receiverRef reference to receiver user
 * @return {void}
 */
function sendNotifications(
  messageId: string,
  payload: any,
  tokens: string[],
  receiverRef: any
): void {
  const tokensToRemove: string[] = [];

  const messagesCollection = "Messages";

  admin
    .messaging()
    .sendToDevice(tokens, payload)
    .then((response) => {
      console.log("Notifications sent");
      admin.firestore().collection(messagesCollection).doc(messageId).update({
        IsNotificationSent: true,
      });

      response.results.forEach((result, index) => {
        const error = result.error;
        if (error) {
          console.error(
            "Failure sending notification to",
            tokens[index],
            error
          );
          // Cleanup the tokens who are not registered anymore.
          if (
            error.code === "messaging/invalid-registration-token" ||
            error.code === "messaging/registration-token-not-registered"
          ) {
            tokensToRemove.push(tokens[index]);
          }
        }
      });
    });

  if (tokensToRemove.length > 0) {
    receiverRef.update({
      fcmTokens: admin.firestore.FieldValue.arrayRemove(tokensToRemove),
    });
  }
}
