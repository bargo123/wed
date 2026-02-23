import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import 'package:toastification/toastification.dart';
import 'package:wesal/auth_handler.dart';
import 'package:wesal/firebase_options.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/core/utils/language_preference_manager.dart';
import 'package:wesal/src/core/services/notification_service.dart';
import 'package:wesal/src/core/services/presence_service.dart';
import 'package:wesal/src/di/di_init.dart';
import 'package:wesal/src/presentation/navigation/app_routes.dart';
import 'package:wesal/src/presentation/navigation/routes_constants.dart';

import 'package:wesal_ui_system/wesal_ui_system.dart';

final GlobalKey<NavigatorState> globalNavigatorKey =
    GlobalKey<NavigatorState>();

FToast fToast = FToast();

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  configureDependencies();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  
  // Initialize Firebase App Check
  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.debug, // Use debug provider for development
    appleProvider: AppleProvider.debug, // Use debug provider for development
  );
  
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  bool _isLoading = true;
  bool _isAuthenticated = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeApp();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    
    switch (state) {
      case AppLifecycleState.resumed:
        // App is in foreground
        diContainer<PresenceService>().setOnline();
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        // App is in background or closed
        diContainer<PresenceService>().setOffline();
        break;
      case AppLifecycleState.hidden:
        // App is hidden
        diContainer<PresenceService>().setOffline();
        break;
    }
  }

  Future<void> _initializeApp() async {
    try {
      // Small delay to ensure smooth transition
      await Future.delayed(const Duration(milliseconds: 100));

      // Initialize Google Sign-In with server client ID
      diContainer<GoogleSignIn>().initialize(serverClientId:"122167097029-v7m0vqen34nei0imk33v10ahprfs4dne.apps.googleusercontent.com");
   

      // Initialize notification service
      await diContainer<NotificationService>().initialize();

      final canSignIn = await diContainer<AuthHandler>().canUserSignin();
      
      // Initialize presence service only if user is authenticated
      if (canSignIn) {
        await diContainer<PresenceService>().initialize();
      }

      if (mounted) {
        setState(() {
          _isAuthenticated = canSignIn;
          _isLoading = false;
        });
        print("Authentication check complete. Authenticated: $canSignIn");
      }
    } catch (e) {
      print("Error during initialization: $e");
      if (mounted) {
        setState(() {
          _isAuthenticated = false;
          _isLoading = false;
        });
      }
    } finally {
      FlutterNativeSplash.remove();
    }
  }

  Widget _buildLoadingScreen(LanguagePreferenceManager languageManager) {
    return ToastificationWrapper(config: ToastificationConfig(
        maxTitleLines: 2,
        maxDescriptionLines: 6,
        marginBuilder: (context, alignment) =>
            const EdgeInsets.fromLTRB(0, 16, 0, 110),
      ),child:MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: globalNavigatorKey,
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 20),
              Text('Loading...', style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
      supportedLocales: WesalLocalization.supportedLocales,
      localizationsDelegates: WesalLocalization.localizationsDelegates,
      locale: Locale(languageManager.currentLanguage, ''),
    ));
  }

  Widget _buildMainApp(LanguagePreferenceManager languageManager) {
    final initialRoute = _isAuthenticated
        ? RoutesConstants.navBar
        : RoutesConstants.signinScreen;

    return ToastificationWrapper(config: ToastificationConfig(
        maxTitleLines: 2,
        maxDescriptionLines: 6,
        marginBuilder: (context, alignment) =>
            const EdgeInsets.fromLTRB(0, 16, 0, 110),
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        key: ValueKey(_isAuthenticated), // Force rebuild when auth state changes
        initialRoute: initialRoute,
        routes: routes,
        supportedLocales: WesalLocalization.supportedLocales,
        localizationsDelegates: WesalLocalization.localizationsDelegates,
        locale: Locale(languageManager.currentLanguage, ''),
        builder: (context, child) {
          return WesalTheme(data: appTheme, child: child!);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<LanguagePreferenceManager>(
          create: (context) => diContainer<LanguagePreferenceManager>(),
        ),
  
      ],
      child: Consumer<LanguagePreferenceManager>(
        builder: (context, languageManager, child) {
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _isLoading ? _buildLoadingScreen(languageManager) : _buildMainApp(languageManager),
          );
        },
      ),
    );
  }
}
