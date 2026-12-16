
import 'package:flutter/material.dart';

void main() {
  runApp(const FitPulseApp());
}

class FitPulseApp extends StatelessWidget {
  const FitPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FitPulse',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101713),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB9F56A),
          brightness: Brightness.dark,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class Workout {
  final String name;
  final String category;
  final int durationMinutes;
  bool isDone;

  Workout({
    required this.name,
    required this.category,
    required this.durationMinutes,
    this.isDone = false,
  });
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Workout> workouts = [
    Workout(name: 'Morning Run', category: 'Cardio', durationMinutes: 25),
    Workout(name: 'Push Up Challenge', category: 'Strength', durationMinutes: 15),
    Workout(name: 'Full Body Yoga', category: 'Yoga', durationMinutes: 30),
    Workout(name: 'Cycling Session', category: 'Cardio', durationMinutes: 20),
    Workout(name: 'Core Training', category: 'Strength', durationMinutes: 18),
    Workout(name: 'Evening Stretch', category: 'Yoga', durationMinutes: 12),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: selectedIndex == 0
            ? homeScreen()
            : workoutScreen(),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF19221C),
        indicatorColor: const Color(0xFFB9F56A),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: Colors.black),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.fitness_center),
            label: 'Workouts',
          ),
        ],
      ),
    );
  }

  Widget homeScreen() {
    final completed = workouts.where((w) => w.isDone).length;
    final minutes = workouts
        .where((w) => w.isDone)
        .fold<int>(0, (sum, w) => sum + w.durationMinutes);

    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('FITPULSE',
                    style: TextStyle(
                      color: Color(0xFFB9F56A),
                      letterSpacing: 3,
                      fontWeight: FontWeight.bold,
                    )),
                SizedBox(height: 8),
                Text('Good morning 👋',
                    style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
                Text('Ready to move today?',
                    style: TextStyle(color: Colors.white60)),
              ],
            ),
            const CircleAvatar(
              radius: 25,
              backgroundColor: Color(0xFF29372B),
              child: Icon(Icons.person, color: Color(0xFFB9F56A)),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFFB9F56A),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('YOUR FITNESS JOURNEY',
                        style: TextStyle(color: Colors.black54, fontSize: 11)),
                    SizedBox(height: 10),
                    Text('Small steps.\nBig results.',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        )),
                  ],
                ),
              ),
              const Icon(Icons.directions_run, size: 65, color: Colors.black),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text('Your Activity',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        Row(
          children: [
            statCard('Workouts', '$completed/6', Icons.fitness_center),
            const SizedBox(width: 10),
            statCard('Minutes', '$minutes', Icons.timer_outlined),
            const SizedBox(width: 10),
            statCard('Streak', '${completed > 0 ? 1 : 0}', Icons.local_fire_department),
          ],
        ),
        const SizedBox(height: 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Weekly Progress',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
            Text('$completed / 6',
                style: const TextStyle(color: Color(0xFFB9F56A))),
          ],
        ),
        const SizedBox(height: 15),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: completed / 6,
            minHeight: 12,
            backgroundColor: const Color(0xFF29372B),
            color: const Color(0xFFB9F56A),
          ),
        ),
        const SizedBox(height: 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Today’s Workouts',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
            TextButton(
              onPressed: () => setState(() => selectedIndex = 1),
              child: const Text('View all'),
            ),
          ],
        ),
        ...workouts.take(3).map(workoutCard),
      ],
    );
  }

  Widget statCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1B2720),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFFB9F56A), size: 25),
            const SizedBox(height: 12),
            Text(value,
                style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text(title,
                style: const TextStyle(fontSize: 11, color: Colors.white60)),
          ],
        ),
      ),
    );
  }

  Widget workoutCard(Workout workout) {
    final icon = workout.category == 'Cardio'
        ? Icons.directions_run
        : workout.category == 'Yoga'
            ? Icons.self_improvement
            : Icons.fitness_center;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2720),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFF29372B),
            child: Icon(icon, color: const Color(0xFFB9F56A)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(workout.name,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text('${workout.category} • ${workout.durationMinutes} min',
                    style: const TextStyle(color: Colors.white60, fontSize: 12)),
              ],
            ),
          ),
          Checkbox(
            value: workout.isDone,
            activeColor: const Color(0xFFB9F56A),
            checkColor: Colors.black,
            onChanged: (value) {
              setState(() => workout.isDone = value ?? false);
            },
          ),
        ],
      ),
    );
  }

  Widget workoutScreen() {
    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        const Text('Your Workouts',
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Stay consistent. Get stronger.',
            style: TextStyle(color: Colors.white60)),
        const SizedBox(height: 25),
        ...workouts.map(workoutCard),
      ],
    );
  }
}
