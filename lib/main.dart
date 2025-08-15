import 'package:assistant/blocs/chatbot.bloc.dart';
import 'package:assistant/blocs/login.bloc.dart';
import 'package:assistant/pages/assistantpage.dart';
import 'package:assistant/pages/loginpage.dart';
import 'package:assistant/tools/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

late FlutterSecureStorage storage;


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  storage = FlutterSecureStorage();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp, // Verrouille en portrait haut
  ]).then((_) {
    runApp(const RootApp());
  });
}

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context)=> LoginBloc()),
        BlocProvider(
          create: (context) => ChatBloc(),
          child: Assistantpage(),
        ),
        /*BlocProvider(create: (context)=> PasswordVisibilityBloc()),
        BlocProvider(create: (context)=> CheckboxCheckedBloc()),
        BlocProvider(create: (context)=> PasswordComparaisonBloc()),
        BlocProvider(create: (context)=> PasswordConfirmationVisibilityBloc()),
        BlocProvider(create: (context)=> AcceuilBloc()),
        BlocProvider(create: (context)=> RefreshBloc()),
        BlocProvider(create: (context)=> RechercherPhotoBloc()),
        BlocProvider(create: (context)=> DeconnexionBloc()),
        BlocProvider(create: (context)=> CartBloc()), */
      ],
      child: const MyApp(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Orange Digital Assistant',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
      ),
      home: const LoginPage(),
    );
  }
}

