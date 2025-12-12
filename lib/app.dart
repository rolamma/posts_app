import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter_application_1/viewmodels/login_viewmodel.dart';
import 'package:flutter_application_1/viewmodels/posts_viewmodel.dart';
import 'package:flutter_application_1/viewmodels/create_post_viewmodel.dart';

import 'package:flutter_application_1/views/login_view.dart';
import 'package:flutter_application_1/views/posts_view.dart';

import 'package:flutter_application_1/core/shared_prefs/local_storage.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    bool logged = AppLocalStorage.isLoggedIn();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => PostsViewModel()),
        ChangeNotifierProvider(create: (_) => CreatePostViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: logged ? const PostsView() : const LoginView(),
      ),
    );
  }
}
