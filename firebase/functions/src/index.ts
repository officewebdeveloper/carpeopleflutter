import sendNotificationModule = require("./send-notification");
import deleteMessagesModule = require("./delete-messages");

export const sendNotification = sendNotificationModule.handler;

export const deleteMessages = deleteMessagesModule.handler;

