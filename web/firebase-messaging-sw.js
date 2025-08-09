importScripts("https://www.gstatic.com/firebasejs/8.6.1/firebase-app.js");
importScripts("https://www.gstatic.com/firebasejs/8.6.1/firebase-messaging.js");

//Using singleton breaks instantiating messaging()
// App firebase = FirebaseWeb.instance.app;


firebase.initializeApp({
    apiKey: "AIzaSyDOi9LJSDW1b5d6oC-DVJzYv2rrN1En6n8",
    authDomain: "swappy-b5ea3.firebaseapp.com",
    projectId: "swappy-b5ea3",
    storageBucket: "swappy-b5ea3.appspot.com",
    messagingSenderId: "378520905319",
    appId: "1:378520905319:web:e33508086b275ade0416c2",
    measurementId: "G-2FL4NHP8P2"
});

const messaging = firebase.messaging();
messaging.setBackgroundMessageHandler(function (payload) {
    const promiseChain = clients
        .matchAll({
            type: "window",
            includeUncontrolled: true
        })
        .then(windowClients => {
            for (let i = 0; i < windowClients.length; i++) {
                const windowClient = windowClients[i];
                windowClient.postMessage(payload);
            }
        })
        .then(() => {
            return registration.showNotification("New Message");
        });
    return promiseChain;
});
self.addEventListener('notificationclick', function (event) {
    console.log('notification received: ', event)
});