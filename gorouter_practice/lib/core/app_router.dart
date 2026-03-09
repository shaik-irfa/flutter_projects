import 'package:go_router/go_router.dart';
import 'package:flutter/rendering.dart';
import 'package:gorouter_practice/auth/login_sc.dart';

final approuter = GoRouter(
  routes: [
    GoRoute(path:'/login', builder: (context, state)=> const Loginscreen(),),
    ],
    );