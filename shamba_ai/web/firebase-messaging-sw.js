importScripts('https://www.gstatic.com/firebasejs/10.12.3/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.12.3/firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: self.FIREBASE_WEB_API_KEY || 'web-api-key',
  appId: self.FIREBASE_WEB_APP_ID || 'web-app-id',
  messagingSenderId: self.FIREBASE_MESSAGING_SENDER_ID || 'sender-id',
  projectId: self.FIREBASE_PROJECT_ID || 'shamba-ai',
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  const title = payload.notification?.title ?? 'SHAMBA AI';
  const options = {
    body: payload.notification?.body ?? 'Background message received.'
  };
  self.registration.showNotification(title, options);
});
