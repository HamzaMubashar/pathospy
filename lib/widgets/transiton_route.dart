import 'package:flutter/material.dart';

Route createRoute(Widget screen, int millisecond) {
  return PageRouteBuilder(
    transitionDuration: Duration(milliseconds: millisecond),
    reverseTransitionDuration: Duration(milliseconds: millisecond),
    pageBuilder: (context, animation, secondaryAnimation) => screen,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const curve = Curves.easeInOut;
      var curvedAnimation = CurvedAnimation(parent: animation, curve: curve);

      return FadeTransition(
        opacity: curvedAnimation,
        child: Material(
          color: Colors.transparent, // Prevent font styling issues
          child: child,
        ),
      );
    },
  );
}
