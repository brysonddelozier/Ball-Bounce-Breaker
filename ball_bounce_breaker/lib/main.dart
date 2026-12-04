import 'package:ball_bounce_breaker/pages/game_state.dart';
import 'package:flutter/material.dart';
import 'package:ball_bounce_breaker/pages/end_screen.dart';
import 'package:ball_bounce_breaker/pages/game_screen.dart';
import 'package:ball_bounce_breaker/pages/start_screen.dart';
import 'package:lock_orientation_screen/lock_orientation_screen.dart';

void main() {
  final gameState = GameState();
  gameState.saveScore;
  runApp(MyApp(gameState: gameState));
}

class MyApp extends StatelessWidget {
  final GameState gameState;
  const MyApp({super.key, required this.gameState});

  @override
  Widget build(BuildContext contest) {
    return LockOrientation(
      child: MaterialApp(
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        fontFamily: 'monospace',
        scaffoldBackgroundColor: const Color(0xFF0A0A1F),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A0A1F),
          surfaceTintColor: Colors.transparent,
          centerTitle: true,
          shape: Border(bottom: BorderSide(color: Colors.pinkAccent, width: 3)),
          titleTextStyle: TextStyle(
            fontFamily: 'monospace',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            color: Colors.cyanAccent,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.cyanAccent,
            foregroundColor: Colors.black,
            disabledBackgroundColor: const Color(0xFF3A3A5A),
            disabledForegroundColor: const Color(0xFF7A7AB0),
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
              side: BorderSide(color: Colors.white, width: 2),
            ),
            textStyle: const TextStyle(
              fontFamily: 'monospace',
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => StartScreen(gameState: gameState),
        '/game': (context) => GameScreen(gameState: gameState),
        '/end': (context) => EndScreen(gameState: gameState),
      }
      ),
    );
  }
  /*Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multi Page Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const StartScreen(),
        '/game': (context) => const GameScreen(),
        '/end': (context) => const EndScreen(),
      },
    );
  }*/
}

