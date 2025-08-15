import 'package:arch_mvmm/viewmodels/movie_viewmodel.dart';
import 'package:arch_mvmm/views/movie_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => MovieViewModel())],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: MovieView()),
    );
  }
}
