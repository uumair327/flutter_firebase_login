// Firebase configuration for web
const firebaseConfig = {
  apiKey: "AIzaSyAAYO_5plHYuioiBziVdVDUh1WfSesCzz8",
  authDomain: "flutter-firebase-login-b91b2.firebaseapp.com",
  projectId: "flutter-firebase-login-b91b2",
  storageBucket: "flutter-firebase-login-b91b2.firebasestorage.app",
  messagingSenderId: "277091966180",
  appId: "1:277091966180:web:9cd7403eb14812ef5060f1"
};

// Initialize Firebase
if (typeof firebase !== 'undefined' && firebase.apps.length === 0) {
  firebase.initializeApp(firebaseConfig);
}