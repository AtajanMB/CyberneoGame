import 'package:cyberneo/l10n/app_localizations.dart';
import 'package:cyberneo/screens/game_over_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:async';
import 'dart:math';

import '../constants.dart';

class GameScreen extends StatefulWidget {
  final GameMode mode;

  const GameScreen({super.key, required this.mode});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin {
  Timer? timer;
  int countdown = 10;
  int maxFails = 3;
  int fails = 0;
  int bal = 0;
  double timePerAction = 10.0;
  late ActionType currentAction;
  bool isRed = false;
  bool isLose = false;
  final random = Random();

  double arrowX = 0.0;
  double arrowY = 0.0;
  bool arrowVisible = true;

  double glowX = 0.0;
  double glowY = 0.0;
  bool glowVisible = false;
  double exitDistance = 100;
  late AnimationController _glowController;
  late Animation<double> _glowScale;
  double containerWidth = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      containerWidth = MediaQuery.of(context).size.width - 100;
      exitDistance = containerWidth / 2;
    });

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _glowScale = Tween<double>(begin: 0.5, end: 1.5).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeOut),
    );
    resetGame();
  }

  void resetGame() {
    fails = 0;
    bal = 0;
    timePerAction = widget.mode == GameMode.solo ? 10.0 : 4.0;
    countdown = timePerAction.toInt();
    startCountdown();
    nextAction();
  }

  void startCountdown() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown > 0) {
        setState(() {
          countdown--;
        });
      } else {
        timer.cancel();
        if (!isLose) handleFail();
      }
    });
  }

  void handleFail() {
    setState(() {
      fails++;
      isRed = true;
      // countdown = -1;
    });

    if (fails >= maxFails) loseGame();

    Future.delayed(const Duration(seconds: 1), () {
      if (!isLose) {
        setState(() {
          isRed = false;
        });
        nextAction();
      }
    });
  }

  void loseGame() {
    setState(() {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => GameOverScreen(
            gameMode: widget.mode,
          ),
        ),
      );
      isLose = true;
      timer?.cancel();
    });
  }

  void nextAction() {
    setState(() {
      currentAction = getRandomAction();
      if (timePerAction > (widget.mode == GameMode.solo ? 2.0 : 1.0)) {
        timePerAction -= 0.2;
      }
    });
    countdown = timePerAction.toInt();
    startCountdown();
  }

  ActionType getRandomAction() {
    if (widget.mode == GameMode.chaos) {
      return ActionType.values[random.nextInt(4)];
    } else {
      return ActionType.values[random.nextInt(5)];
    }
  }

  String getActionText() {
    switch (currentAction) {
      case ActionType.swipeLeft:
        return AppLocalizations.of(context).translate('swipe_left');
      case ActionType.swipeRight:
        return AppLocalizations.of(context).translate('swipe_right');
      case ActionType.swipeUp:
        return AppLocalizations.of(context).translate('swipe_up');
      case ActionType.swipeDown:
        return AppLocalizations.of(context).translate('swipe_down');
      case ActionType.tap:
        return AppLocalizations.of(context).translate('tap');
    }
  }

  void checkAction(ActionType action) {
    if (action == currentAction) {
      setState(() {
        switch (action) {
          case ActionType.swipeLeft:
            arrowX = -exitDistance;
            glowX = arrowX + exitDistance; // Glow appears 100px to the right
            arrowY = 0;
            glowY = 0;
            break;
          case ActionType.swipeRight:
            arrowX = exitDistance;
            glowX = arrowX - exitDistance; // Glow appears 100px to the left
            arrowY = 0;
            glowY = 0;
            break;
          case ActionType.swipeUp:
            arrowY = -exitDistance;
            glowY = arrowY + exitDistance; // Glow appears 100px below
            arrowX = 0;
            glowX = 0;
            break;
          case ActionType.swipeDown:
            arrowY = exitDistance;
            glowY = arrowY - exitDistance; // Glow appears 100px above
            arrowX = 0;
            glowX = 0;
            break;
          case ActionType.tap:
            break;
        }

        bal++;
      });

      // Hide arrow & glow after animation
      Future.delayed(const Duration(milliseconds: 400), () {
        setState(() {
          arrowVisible = false;
          glowVisible = false;
        });

        // Respawn new arrow & glow at the center
        Future.delayed(const Duration(milliseconds: 400), () {
          setState(() {
            nextAction();
            arrowX = 0;
            arrowY = 0;
            glowX = 0;
            glowY = 0;
            arrowVisible = true;
            glowVisible = false;
          });
        });
      });
    } else {
      glowVisible = false;
      glowX = 0;
      glowY = 0;
      handleFail();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/background.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          GestureDetector(
            onPanStart: (_) {
              setState(() {
                glowVisible = true; // Show glow effect on swipe start
                switch (currentAction) {
                  case ActionType.swipeLeft:
                    glowX = arrowX + exitDistance;
                    glowY = 0;
                  case ActionType.swipeRight:
                    glowX = arrowX - exitDistance;
                    glowY = 0;
                  case ActionType.swipeUp:
                    glowY = arrowY + exitDistance;
                    glowX = 0;
                  case ActionType.swipeDown:
                    glowY = arrowY - exitDistance;
                    glowX = 0;
                  case ActionType.tap:
                    break;
                }
              });
            },
            onPanEnd: (details) {
              final velocity = details.velocity.pixelsPerSecond;
              final dx = velocity.dx;
              final dy = velocity.dy;

              if (dx.abs() > dy.abs() && dx.abs() > 100) {
                // Горизонтальный свайп
                if (dx > 0) {
                  checkAction(ActionType.swipeRight);
                } else {
                  checkAction(ActionType.swipeLeft);
                }
              } else if (dy.abs() > dx.abs() && dy.abs() > 100) {
                // Вертикальный свайп
                if (dy > 0) {
                  checkAction(ActionType.swipeDown);
                } else {
                  checkAction(ActionType.swipeUp);
                }
              }
            },
            onLongPress: () => checkAction(ActionType.tap),
            onLongPressStart: (_) {
              if (currentAction == ActionType.tap) {
                setState(() {
                  glowVisible = true;
                });
                _glowController.forward();
              }
            },
            onLongPressEnd: (_) {
              if (currentAction == ActionType.tap) {
                _glowController.reverse().then((_) {
                  setState(() {
                    glowVisible = false;
                  });
                });
              }
            },
            child: Stack(
              children: [
                // Timer and Title
                Positioned(top: 60, left: 20, child: gameTimer(countdown + 1)),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        getActionText(),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontFamily: 'PixelFont',
                          fontWeight: FontWeight.bold,
                          fontSize: 32,
                        ),
                      ),
                      const SizedBox(height: 40),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        width: containerWidth,
                        height: containerWidth,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: isRed
                              ? Colors.red
                              : [Colors.green, Colors.blue, Colors.purple]
                                  .elementAt(random.nextInt(3)),
                          border: Border.all(
                            color: Colors.white,
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.4),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            if (glowVisible && currentAction == ActionType.tap)
                              AnimatedBuilder(
                                animation: _glowController,
                                builder: (context, child) {
                                  return ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: Transform.scale(
                                      scale: _glowScale.value,
                                      child: child,
                                    ),
                                  );
                                },
                                child: Container(
                                  width: containerWidth,
                                  height: containerWidth,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: Colors.white.withOpacity(0.2),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.4),
                                        blurRadius: 20,
                                        spreadRadius: 10,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            if (glowVisible)
                              AnimatedPositioned(
                                duration: const Duration(milliseconds: 0),
                                left: glowX,
                                top: glowY,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Container(
                                    width: containerWidth,
                                    height: containerWidth,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.white.withOpacity(0.2),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.white.withOpacity(0.4),
                                          blurRadius: 20,
                                          spreadRadius: 10,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            if (arrowVisible)
                              AnimatedPositioned(
                                width: containerWidth,
                                height: containerWidth,
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeOut,
                                left: arrowX,
                                top: arrowY,
                                child: Padding(
                                  padding: const EdgeInsets.all(50.0),
                                  child: SvgPicture.asset(
                                    switch (currentAction) {
                                      ActionType.swipeLeft =>
                                        "assets/icons/left_arrow.svg",
                                      ActionType.swipeRight =>
                                        "assets/icons/right_arrow.svg",
                                      ActionType.swipeUp =>
                                        "assets/icons/up_arrow.svg",
                                      ActionType.swipeDown =>
                                        "assets/icons/down_arrow.svg",
                                      ActionType.tap =>
                                        "assets/icons/Round.svg",
                                    },
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget gameTimer(int timeLeft) {
    return Row(
      children: [
        SvgPicture.asset(
          'assets/icons/Clock.svg',
          width: 18.0,
        ),
        // const Icon(Icons.monetization_on, color: Colors.white, size: 18),
        const SizedBox(width: 4),
        Text(
          '${timeLeft.toStringAsFixed(1)} c', // "c" as currency/seconds
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontFamily: 'PixelFont', // Example pixel/retro font
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }
}
