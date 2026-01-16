import 'package:flutter/material.dart';
import 'widgets/profile_drawer.dart';
import 'widgets/legend_banner.dart';
import 'widgets/popular_movies_section.dart';
import 'widgets/manage_movie_buttons.dart';
import 'widgets/top_movies_chart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LEGEND CINEMA',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          primary: Colors.red[700]!,
        ),
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'LEGEND CINEMA',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      drawer: const ProfileDrawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const LegendBanner(),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'Good morning Admin',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 24),
            const PopularMoviesSection(),
            const SizedBox(height: 32),
            const ManageMovieButtons(),
            const SizedBox(height: 32),
            const TopMoviesChart(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
