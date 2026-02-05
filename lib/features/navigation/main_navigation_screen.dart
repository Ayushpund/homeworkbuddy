import 'package:flutter/material.dart';
import 'package:homework_buddy/core/presentation/widgets/game_bottom_nav.dart';
import 'package:homework_buddy/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:homework_buddy/features/problem_solver/presentation/screens/problem_solver_screen.dart';
import 'package:homework_buddy/features/leaderboard/presentation/screens/leaderboard_screen.dart';
import 'package:homework_buddy/features/rewards/presentation/screens/rewards_screen.dart';
import 'package:homework_buddy/features/profile/presentation/screens/profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  void _navigateToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      DashboardScreen(onNavigate: _navigateToTab),
      const ProblemSolverScreen(),
      const LeaderboardScreen(),
      const RewardsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: GameBottomNav(
        currentIndex: _currentIndex,
        onTap: _navigateToTab,
      ),
    );
  }
}
