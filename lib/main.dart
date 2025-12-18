import 'package:authentication_repository/authentication_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_firebase_login/app/app.dart';

Future<void> main() async {
  
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = const AppBlocObserver();

  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyAAYO_5plHYuioiBziVdVDUh1WfSesCzz8",
        authDomain: "flutter-firebase-login-b91b2.firebaseapp.com",
        projectId: "flutter-firebase-login-b91b2",
        storageBucket: "flutter-firebase-login-b91b2.firebasestorage.app",
        messagingSenderId: "277091966180",
        appId: "1:277091966180:web:9cd7403eb14812ef5060f1",
      ),
    );
  } else {
    await Firebase.initializeApp();
  }

  final authenticationRepository = AuthenticationRepository();
  await authenticationRepository.user.first;

  runApp(App(authenticationRepository: authenticationRepository));
}
