import 'package:flutter/material.dart';
import 'models/workout.dart';
import 'widgets/workout_card.dart';

const bg = Color(0xFF101713);
const surface = Color(0xFF19231F);
const accent = Color(0xFFB8F36B);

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
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: accent,
          surface: surface,
        ),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Workout> workouts = [
    Workout(name: 'Full Body Strength', category: 'Strength', durationMinutes: 35),
    Workout(name: 'Morning Run', category: 'Cardio', durationMinutes: 25),
    Workout(name: 'Power Yoga', category: 'Yoga', durationMinutes: 30),
    Workout(name: 'Core Crusher', category: 'Strength', durationMinutes: 20),
    Workout(name: 'HIIT Burnout', category: 'Cardio', durationMinutes: 18),
    Workout(name: 'Flexibility Flow', category: 'Yoga', durationMinutes: 15),
  ];

  int get completed => workouts.where((w) => w.isDone).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: selectedIndex == 0
            ? homeScreen()
            : workoutScreen(),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: surface,
        indicatorColor: accent.withOpacity(0.18),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.fitness_center_rounded),
            label: 'Workouts',
          ),
        ],
      ),
    );
  }

  Widget homeScreen() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('FITPULSE',
                    style: TextStyle(
                        color: accent,
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 3)),
                SizedBox(height: 8),
                Text('Let’s get moving.',
                    style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
              ],
            ),
            const CircleAvatar(
              radius: 25,
              backgroundColor: surface,
              child: Icon(Icons.person, color: accent, size: 28),
            ),
          ],
        ),
        const SizedBox(height: 26),

        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: const LinearGradient(
              colors: [Color(0xFF31452B), Color(0xFF1C2A22)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('YOUR FITNESS JOURNEY',
                  style: TextStyle(
                      color: accent,
                      fontSize: 11,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 13),
              const Text('Stronger every day.',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Small steps. Big results.',
                  style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 22),
              SizedBox(
                height: 46,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: bg,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () => setState(() => selectedIndex = 1),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Explore workouts',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),
        const Text('YOUR ACTIVITY',
            style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5)),
        const SizedBox(height: 15),

        Row(
          children: [
            statCard('Workouts', '$completed/6', Icons.fitness_center),
            const SizedBox(width: 10),
            statCard('Minutes', '${completed * 25}', Icons.timer_outlined),
            const SizedBox(width: 10),
            statCard('Streak', '3 days', Icons.local_fire_department),
          ],
        ),

        const SizedBox(height: 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Weekly goal',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            Text('$completed / 6 completed',
                style: const TextStyle(color: accent, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: completed / 6,
            minHeight: 10,
            backgroundColor: surface,
            color: accent,
          ),
        ),

        const SizedBox(height: 28),
        const Text('TODAY’S PLAN',
            style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5)),
        const SizedBox(height: 15),

        ...workouts.take(3).map((workout) => WorkoutCard(
              workout: workout,
              onToggle: () => setState(() {
                workout.isDone = !workout.isDone;
              }),
            )),
      ],
    );
  }

  Widget statCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 8),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: accent, size: 23),
            const SizedBox(height: 10),
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 17)),
            const SizedBox(height: 5),
            Text(title,
                style: const TextStyle(
                    color: Colors.white54, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget workoutScreen() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('TRAINING',
            style: TextStyle(
                color: accent,
                fontWeight: FontWeight.bold,
                letterSpacing: 3)),
        const SizedBox(height: 8),
        const Text('Workout Library',
            style: TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Choose your session. Build your strength.',
            style: TextStyle(color: Colors.white54)),
        const SizedBox(height: 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('ALL WORKOUTS',
                style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5)),
            Text('${workouts.length} sessions',
                style: const TextStyle(color: accent, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 15),
        ListView.builder(
          itemCount: workouts.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final workout = workouts[index];
            return WorkoutCard(
              workout: workout,
              onToggle: () => setState(() {
                workout.isDone = !workout.isDone;
              }),
            );
          },
        ),
      ],
    );
  }
}