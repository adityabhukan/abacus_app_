import 'package:abacus_app11/core/network/api_service.dart';
import 'package:abacus_app11/features/data/repositories/practice_repository_impl.dart';
import 'package:abacus_app11/features/presentation/pages/levels/viewmodel/level_viewmodel.dart';
import 'package:abacus_app11/features/presentation/pages/login_page/viewmodel/login_viewmodel.dart';
import 'package:abacus_app11/features/presentation/pages/practice_page.dart/viewmodels/practice_viewmodel.dart';
import 'package:abacus_app11/features/presentation/pages/profile_page/viewmodel/profile_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import 'features/presentation/pages/login_page/login_page.dart';
import 'features/presentation/pages/practice_page.dart/viewmodels/practice_detail_viewmodel.dart';
import 'features/presentation/pages/practice_page.dart/viewmodels/practice_history_viewmodel.dart';
import 'features/presentation/pages/signup_page/viewmodel/signup_viewmodel.dart';
import 'features/presentation/pages/institution_admin/viewmodel/login_page_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await SharedPref.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => LoginViewModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => SignupViewModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => InstitutionLoginViewModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => ProfileViewModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => LevelViewModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => PracticeViewModel(
            PracticeRepositoryImpl(ApiService()),
        ),
        ),
        ChangeNotifierProvider(
          create: (_) => PracticeHistoryViewModel(
            PracticeRepositoryImpl(ApiService()),
        ),
        ),
        ChangeNotifierProvider(
          create: (_) => PracticeDetailViewModel(
            PracticeRepositoryImpl(ApiService()),
        ),
      ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Abacus Master',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
          ),
        ),
        home: const LoginPage(),
      ),
    );
  }
}