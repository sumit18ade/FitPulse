
import 'package:flutter/material.dart';

void main() {
  runApp(const FitPulseApp());
}

// ================= THEME =================

const Color bg = Color(0xFF090F0C);
const Color panel = Color(0xFF151F19);
const Color panel2 = Color(0xFF1D2A21);
const Color lime = Color(0xFFC6F36B);
const Color muted = Color(0xFF91A096);
const Color white = Color(0xFFF5F8F4);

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
        primaryColor: lime,
        colorScheme: const ColorScheme.dark(
          primary: lime,
          surface: panel,
        ),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: bg,
          foregroundColor: white,
          elevation: 0,
        ),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Color(0xFF101912),
          indicatorColor: Color(0xFF293A2A),
          labelTextStyle: WidgetStatePropertyAll(
            TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

// ================= WORKOUT MODEL =================

class Workout {
  final String id;
  final String name;
  final String category;
  final int duration;
  final int calories;
  final String difficulty;
  final String description;
  bool isDone;

  Workout({
    required this.id,
    required this.name,
    required this.category,
    required this.duration,
    required this.calories,
    required this.difficulty,
    required this.description,
    this.isDone = false,
  });
}

// ================= MAIN SCREEN =================

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;
  String userName = 'Sumit';
  int weeklyGoal = 5;

  final List<Workout> workouts = [
    Workout(
      id: '1',
      name: 'Full Body Strength',
      category: 'Strength',
      duration: 35,
      calories: 280,
      difficulty: 'Intermediate',
      description: 'Build full-body strength with a balanced session.',
    ),
    Workout(
      id: '2',
      name: 'Morning Run',
      category: 'Cardio',
      duration: 25,
      calories: 220,
      difficulty: 'Beginner',
      description: 'Improve your stamina with a refreshing running session.',
    ),
    Workout(
      id: '3',
      name: 'Power Yoga',
      category: 'Yoga',
      duration: 30,
      calories: 160,
      difficulty: 'Beginner',
      description: 'Improve flexibility, balance and mental focus.',
    ),
    Workout(
      id: '4',
      name: 'Core Crusher',
      category: 'Strength',
      duration: 20,
      calories: 180,
      difficulty: 'Advanced',
      description: 'Strengthen your core with focused exercises.',
    ),
    Workout(
      id: '5',
      name: 'Cycling',
      category: 'Cardio',
      duration: 40,
      calories: 350,
      difficulty: 'Intermediate',
      description: 'A powerful cycling session for endurance.',
    ),
    Workout(
      id: '6',
      name: 'Morning Stretch',
      category: 'Mobility',
      duration: 15,
      calories: 80,
      difficulty: 'Beginner',
      description: 'Start your day with gentle mobility exercises.',
    ),
    Workout(
      id: '7',
      name: 'Upper Body',
      category: 'Strength',
      duration: 30,
      calories: 250,
      difficulty: 'Intermediate',
      description: 'Train your upper body muscles.',
    ),
    Workout(
      id: '8',
      name: 'HIIT Blast',
      category: 'Cardio',
      duration: 22,
      calories: 300,
      difficulty: 'Advanced',
      description: 'High intensity interval training.',
    ),
    Workout(
      id: '9',
      name: 'Relax Yoga',
      category: 'Yoga',
      duration: 25,
      calories: 130,
      difficulty: 'Beginner',
      description: 'Relax and recover with mindful yoga.',
    ),
    Workout(
      id: '10',
      name: 'Leg Day',
      category: 'Strength',
      duration: 40,
      calories: 320,
      difficulty: 'Advanced',
      description: 'Build stronger legs with this workout.',
    ),
    Workout(
      id: '11',
      name: 'Walking',
      category: 'Cardio',
      duration: 30,
      calories: 140,
      difficulty: 'Beginner',
      description: 'A simple walking session for daily activity.',
    ),
    Workout(
      id: '12',
      name: 'Full Body Mobility',
      category: 'Mobility',
      duration: 20,
      calories: 100,
      difficulty: 'Intermediate',
      description: 'Improve your full-body movement.',
    ),
  ];

  int get completed => workouts.where((w) => w.isDone).length;

  int get totalCalories => workouts
      .where((w) => w.isDone)
      .fold(0, (sum, w) => sum + w.calories);

  int get totalMinutes => workouts
      .where((w) => w.isDone)
      .fold(0, (sum, w) => sum + w.duration);

  void toggleWorkout(Workout workout) {
    setState(() {
      workout.isDone = !workout.isDone;
    });
  }

  Future<void> createWorkout() async {
    final workout = await Navigator.push<Workout>(
      context,
      MaterialPageRoute(
        builder: (_) => const AddWorkoutScreen(),
      ),
    );

    if (!mounted || workout == null) return;

    setState(() {
      workouts.insert(0, workout);
      selectedIndex = 1;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Workout created successfully!')),
    );
  }

  void deleteWorkout(Workout workout) {
    setState(() {
      workouts.remove(workout);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${workout.name} deleted'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {
            setState(() {
              workouts.add(workout);
            });
          },
        ),
      ),
    );
  }

  void openDetails(Workout workout) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WorkoutDetailScreen(
          workout: workout,
          onToggle: () => toggleWorkout(workout),
        ),
      ),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        userName: userName,
        workouts: workouts,
        completed: completed,
        calories: totalCalories,
        minutes: totalMinutes,
        goal: weeklyGoal,
        onExplore: () => setState(() => selectedIndex = 1),
        onDetails: openDetails,
        onToggle: toggleWorkout,
      ),
      WorkoutLibraryScreen(
        workouts: workouts,
        onDetails: openDetails,
        onToggle: toggleWorkout,
        onDelete: deleteWorkout,
      ),
      ProgressScreen(
        completed: completed,
        calories: totalCalories,
        minutes: totalMinutes,
        goal: weeklyGoal,
      ),
      ProfileScreen(
        name: userName,
        goal: weeklyGoal,
        onNameChanged: (value) {
          setState(() => userName = value);
        },
        onGoalChanged: (value) {
          setState(() => weeklyGoal = value);
        },
      ),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: selectedIndex,
          children: pages,
        ),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,
      floatingActionButton: SizedBox(
        width: 64,
        height: 64,
        child: FloatingActionButton(
          heroTag: 'createWorkout',
          onPressed: createWorkout,
          backgroundColor: lime,
          foregroundColor: bg,
          elevation: 8,
          shape: const CircleBorder(),
          child: const Icon(Icons.add_rounded, size: 34),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        height: 72,
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.fitness_center_outlined),
            selectedIcon: Icon(Icons.fitness_center),
            label: 'Train',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ================= HOME SCREEN =================

class HomeScreen extends StatelessWidget {
  final String userName;
  final List<Workout> workouts;
  final int completed;
  final int calories;
  final int minutes;
  final int goal;
  final VoidCallback onExplore;
  final ValueChanged<Workout> onDetails;
  final ValueChanged<Workout> onToggle;

  const HomeScreen({
    super.key,
    required this.userName,
    required this.workouts,
    required this.completed,
    required this.calories,
    required this.minutes,
    required this.goal,
    required this.onExplore,
    required this.onDetails,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (completed / goal).clamp(0.0, 1.0);

    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  color: lime,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(
                  Icons.bolt_rounded,
                  color: bg,
                  size: 30,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'FITPULSE',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                    Text(
                      'FITNESS, IN YOUR RHYTHM',
                      style: TextStyle(
                        fontSize: 8,
                        color: muted,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const CircleAvatar(
                backgroundColor: panel2,
                child: Icon(
                  Icons.notifications_none,
                  color: white,
                ),
              ),
              const SizedBox(width: 10),
              CircleAvatar(
                backgroundColor: lime,
                child: Text(
                  userName.isEmpty ? 'U' : userName[0].toUpperCase(),
                  style: const TextStyle(
                    color: bg,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          const SmallLabel('YOUR DAILY FITNESS'),
          const SizedBox(height: 10),
          Text(
            'Good morning, $userName!',
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Ready to make today count?',
            style: TextStyle(color: muted, fontSize: 14),
          ),
          const SizedBox(height: 24),

          // HERO CARD
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(23),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(27),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF344D35),
                  Color(0xFF1C2C21),
                  Color(0xFF111B15),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(
                color: lime.withValues(alpha: 0.25),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SmallLabel('✦  YOUR FITNESS JOURNEY'),
                const SizedBox(height: 18),
                const Text(
                  'Stronger starts\nright here.',
                  style: TextStyle(
                    fontSize: 32,
                    height: 1.12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Build consistency. Celebrate progress.',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 22),
                FilledButton.icon(
                  onPressed: onExplore,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Explore workouts'),
                  style: FilledButton.styleFrom(
                    backgroundColor: lime,
                    foregroundColor: bg,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 17,
                      vertical: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 27),
          const SectionHeading(
            title: 'TODAY AT A GLANCE',
            subtitle: 'Your activity snapshot',
          ),
          const SizedBox(height: 13),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  icon: Icons.local_fire_department,
                  title: 'Calories',
                  value: '$calories',
                  unit: 'kcal',
                  color: const Color(0xFFFFA76B),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: StatCard(
                  icon: Icons.timer_outlined,
                  title: 'Active time',
                  value: '$minutes',
                  unit: 'min',
                  color: const Color(0xFF83E1BB),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: StatCard(
                  icon: Icons.check_circle_outline,
                  title: 'Done',
                  value: '$completed',
                  unit: 'sessions',
                  color: lime,
                ),
              ),
            ],
          ),

          const SizedBox(height: 27),
          const SectionHeading(
            title: 'WEEKLY TARGET',
            subtitle: 'Small steps create big results',
          ),
          const SizedBox(height: 13),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: cardDecoration(),
            child: Row(
              children: [
                SizedBox(
                  height: 65,
                  width: 65,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox.expand(
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 6,
                          backgroundColor: Colors.white10,
                          valueColor:
                              const AlwaysStoppedAnimation(lime),
                        ),
                      ),
                      Text(
                        '${(progress * 100).round()}%',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 17),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Weekly workout goal',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '$completed of $goal sessions completed',
                        style: const TextStyle(
                          color: muted,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                        backgroundColor: Colors.white10,
                        color: lime,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 27),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SectionHeading(
                title: 'TODAY’S PLAN',
                subtitle: 'Recommended sessions',
              ),
              TextButton(
                onPressed: onExplore,
                child: const Text(
                  'View all',
                  style: TextStyle(color: lime),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...workouts.take(3).map(
                (workout) => Padding(
                  padding: const EdgeInsets.only(bottom: 11),
                  child: WorkoutCard(
                    workout: workout,
                    onTap: () => onDetails(workout),
                    onToggle: () => onToggle(workout),
                  ),
                ),
              ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

// ================= WORKOUT LIBRARY =================

class WorkoutLibraryScreen extends StatefulWidget {
  final List<Workout> workouts;
  final ValueChanged<Workout> onDetails;
  final ValueChanged<Workout> onToggle;
  final ValueChanged<Workout> onDelete;

  const WorkoutLibraryScreen({
    super.key,
    required this.workouts,
    required this.onDetails,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  State<WorkoutLibraryScreen> createState() =>
      _WorkoutLibraryScreenState();
}

class _WorkoutLibraryScreenState
    extends State<WorkoutLibraryScreen> {
  String category = 'All';
  String difficulty = 'All';
  String search = '';

  final categories = [
    'All',
    'Strength',
    'Cardio',
    'Yoga',
    'Mobility',
  ];

  final difficulties = [
    'All',
    'Beginner',
    'Intermediate',
    'Advanced',
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = widget.workouts.where((workout) {
      final matchesCategory =
          category == 'All' || workout.category == category;
      final matchesDifficulty =
          difficulty == 'All' || workout.difficulty == difficulty;
      final matchesSearch =
          workout.name.toLowerCase().contains(search.toLowerCase());

      return matchesCategory && matchesDifficulty && matchesSearch;
    }).toList();

    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SmallLabel('TRAIN SMARTER'),
          const SizedBox(height: 8),
          const Text(
            'Workout library',
            style: TextStyle(
              fontSize: 29,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Find a session that fits your energy.',
            style: TextStyle(color: muted),
          ),
          const SizedBox(height: 22),
          TextField(
            onChanged: (value) => setState(() => search = value),
            decoration: InputDecoration(
              hintText: 'Search workouts...',
              prefixIcon: const Icon(Icons.search, color: white),
              filled: true,
              fillColor: panel,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(17),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 17),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(item),
                    selected: category == item,
                    onSelected: (_) {
                      setState(() => category = item);
                    },
                    selectedColor: lime,
                    backgroundColor: panel,
                    labelStyle: TextStyle(
                      color: category == item ? bg : white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: difficulties.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(item),
                    selected: difficulty == item,
                    onSelected: (_) {
                      setState(() => difficulty = item);
                    },
                    selectedColor: panel2,
                    backgroundColor: panel,
                    labelStyle: const TextStyle(
                      color: white,
                      fontSize: 11,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SmallLabel('AVAILABLE SESSIONS'),
              Text(
                '${filtered.length} workouts',
                style: const TextStyle(
                  color: lime,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text(
                      'No workouts found.',
                      style: TextStyle(color: muted),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 100),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final workout = filtered[index];

                      return Dismissible(
                        key: ValueKey(workout.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.delete_outline,
                            color: Colors.redAccent,
                          ),
                        ),
                        onDismissed: (_) {
                          widget.onDelete(workout);
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 11),
                          child: WorkoutCard(
                            workout: workout,
                            onTap: () => widget.onDetails(workout),
                            onToggle: () => widget.onToggle(workout),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ================= WORKOUT CARD =================

class WorkoutCard extends StatelessWidget {
  final Workout workout;
  final VoidCallback onTap;
  final VoidCallback onToggle;

  const WorkoutCard({
    super.key,
    required this.workout,
    required this.onTap,
    required this.onToggle,
  });

  Color get categoryColor {
    switch (workout.category) {
      case 'Strength':
        return const Color(0xFFC6F36B);
      case 'Cardio':
        return const Color(0xFFFFA76B);
      case 'Yoga':
        return const Color(0xFFB69AFF);
      default:
        return const Color(0xFF82DCC2);
    }
  }

  IconData get categoryIcon {
    switch (workout.category) {
      case 'Strength':
        return Icons.fitness_center;
      case 'Cardio':
        return Icons.directions_run;
      case 'Yoga':
        return Icons.self_improvement;
      default:
        return Icons.accessibility_new;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(21),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: cardDecoration(),
        child: Row(
          children: [
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: categoryColor.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(19),
              ),
              child: Icon(
                categoryIcon,
                color: categoryColor,
                size: 30,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    workout.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${workout.category} • ${workout.difficulty}',
                    style: const TextStyle(
                      color: muted,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.schedule,
                        color: muted,
                        size: 13,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${workout.duration} min',
                        style: const TextStyle(
                          color: muted,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(
                        Icons.local_fire_department,
                        color: Color(0xFFFFA76B),
                        size: 14,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '${workout.calories} kcal',
                        style: const TextStyle(
                          color: muted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 7),
            InkWell(
              onTap: onToggle,
              borderRadius: BorderRadius.circular(30),
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: workout.isDone
                      ? lime.withValues(alpha: 0.18)
                      : panel2,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  workout.isDone ? Icons.check : Icons.add,
                  color: lime,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= CREATE WORKOUT =================

class AddWorkoutScreen extends StatefulWidget {
  const AddWorkoutScreen({super.key});

  @override
  State<AddWorkoutScreen> createState() =>
      _AddWorkoutScreenState();
}

class _AddWorkoutScreenState extends State<AddWorkoutScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final durationController = TextEditingController();

  String category = 'Strength';
  String difficulty = 'Beginner';

  @override
  void dispose() {
    nameController.dispose();
    durationController.dispose();
    super.dispose();
  }

  void saveWorkout() {
    if (!formKey.currentState!.validate()) return;

    final duration = int.parse(durationController.text);

    final workout = Workout(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: nameController.text.trim(),
      category: category,
      duration: duration,
      calories: duration * 6,
      difficulty: difficulty,
      description: 'A custom workout created by you.',
    );

    Navigator.pop(context, workout);
  }

  InputDecoration decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: lime),
      filled: true,
      fillColor: panel,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CREATE WORKOUT',
          style: TextStyle(
            fontSize: 13,
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: PageContainer(
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              const SmallLabel('BUILD YOUR SESSION'),
              const SizedBox(height: 10),
              const Text(
                'Create new workout',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Design your own fitness routine.',
                style: TextStyle(color: muted),
              ),
              const SizedBox(height: 27),
              TextFormField(
                controller: nameController,
                decoration: decoration(
                  'Workout name',
                  Icons.fitness_center,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Workout name is required';
                  }
                  if (value.trim().length < 3) {
                    return 'Enter at least 3 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 17),
              DropdownButtonFormField<String>(
                value: category,
                decoration: decoration(
                  'Category',
                  Icons.category_outlined,
                ),
                items: [
                  'Strength',
                  'Cardio',
                  'Yoga',
                  'Mobility',
                ].map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => category = value!);
                },
              ),
              const SizedBox(height: 17),
              TextFormField(
                controller: durationController,
                keyboardType: TextInputType.number,
                decoration: decoration(
                  'Duration in minutes',
                  Icons.timer_outlined,
                ),
                validator: (value) {
                  final number = int.tryParse(value ?? '');
                  if (number == null) return 'Enter a valid number';
                  if (number <= 0) return 'Duration must be positive';
                  if (number > 600) return 'Maximum duration is 600 minutes';
                  return null;
                },
              ),
              const SizedBox(height: 17),
              DropdownButtonFormField<String>(
                value: difficulty,
                decoration: decoration(
                  'Difficulty',
                  Icons.trending_up,
                ),
                items: [
                  'Beginner',
                  'Intermediate',
                  'Advanced',
                ].map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => difficulty = value!);
                },
              ),
              const SizedBox(height: 25),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: cardDecoration(),
                child: const Row(
                  children: [
                    Icon(Icons.lightbulb_outline, color: lime),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Estimated calories are calculated from workout duration.',
                        style: TextStyle(color: muted, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                height: 54,
                child: FilledButton.icon(
                  onPressed: saveWorkout,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text(
                    'Save workout',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: lime,
                    foregroundColor: bg,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= WORKOUT DETAILS =================

class WorkoutDetailScreen extends StatefulWidget {
  final Workout workout;
  final VoidCallback onToggle;

  const WorkoutDetailScreen({
    super.key,
    required this.workout,
    required this.onToggle,
  });

  @override
  State<WorkoutDetailScreen> createState() =>
      _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState
    extends State<WorkoutDetailScreen> {
  int seconds = 0;
  bool running = false;

  @override
  Widget build(BuildContext context) {
    final workout = widget.workout;

    return Scaffold(
      appBar: AppBar(
        title: const Text('WORKOUT DETAILS'),
        centerTitle: true,
      ),
      body: PageContainer(
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                  colors: [Color(0xFF344D35), panel],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.fitness_center,
                    size: 55,
                    color: lime,
                  ),
                  const SizedBox(height: 17),
                  Text(
                    workout.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${workout.category} • ${workout.difficulty}',
                    style: const TextStyle(color: muted),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    icon: Icons.timer,
                    title: 'Duration',
                    value: '${workout.duration}',
                    unit: 'min',
                    color: lime,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    icon: Icons.local_fire_department,
                    title: 'Calories',
                    value: '${workout.calories}',
                    unit: 'kcal',
                    color: const Color(0xFFFFA76B),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 23),
            const SectionHeading(
              title: 'ABOUT THIS WORKOUT',
              subtitle: 'Your training session',
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: cardDecoration(),
              child: Text(
                workout.description,
                style: const TextStyle(
                  color: muted,
                  height: 1.6,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const SectionHeading(
              title: 'SESSION TIMER',
              subtitle: 'Track your workout time',
            ),
            const SizedBox(height: 13),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: cardDecoration(),
              child: Column(
                children: [
                  Text(
                    '${(seconds ~/ 60).toString().padLeft(2, '0')}:'
                    '${(seconds % 60).toString().padLeft(2, '0')}',
                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 17),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton.filled(
                        onPressed: () {
                          setState(() => running = !running);
                          if (running) startTimer();
                        },
                        icon: Icon(
                          running ? Icons.pause : Icons.play_arrow,
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: lime,
                          foregroundColor: bg,
                        ),
                      ),
                      const SizedBox(width: 15),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            running = false;
                            seconds = 0;
                          });
                        },
                        icon: const Icon(Icons.refresh),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: FilledButton.icon(
                onPressed: () {
                  widget.onToggle();
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        workout.isDone
                            ? 'Workout marked completed!'
                            : 'Workout marked incomplete',
                      ),
                    ),
                  );
                },
                icon: Icon(
                  workout.isDone ? Icons.undo : Icons.check,
                ),
                label: Text(
                  workout.isDone
                      ? 'Mark as incomplete'
                      : 'Complete workout',
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: lime,
                  foregroundColor: bg,
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  void startTimer() async {
    while (running && mounted) {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted || !running) break;
      setState(() => seconds++);
    }
  }
}

// ================= PROGRESS =================

class ProgressScreen extends StatelessWidget {
  final int completed;
  final int calories;
  final int minutes;
  final int goal;

  const ProgressScreen({
    super.key,
    required this.completed,
    required this.calories,
    required this.minutes,
    required this.goal,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (completed / goal).clamp(0.0, 1.0);

    return PageContainer(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          const SmallLabel('YOUR PERFORMANCE'),
          const SizedBox(height: 9),
          const Text(
            'Progress',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Every session makes you stronger.',
            style: TextStyle(color: muted),
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: cardDecoration(),
            child: Column(
              children: [
                SizedBox(
                  width: 150,
                  height: 150,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox.expand(
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 11,
                          backgroundColor: Colors.white10,
                          valueColor:
                              const AlwaysStoppedAnimation(lime),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$completed',
                            style: const TextStyle(
                              fontSize: 38,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const Text(
                            'COMPLETED',
                            style: TextStyle(
                              fontSize: 9,
                              color: muted,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Weekly workout goal',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$completed out of $goal sessions',
                  style: const TextStyle(color: muted),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const SectionHeading(
            title: 'YOUR STATISTICS',
            subtitle: 'Your completed workout totals',
          ),
          const SizedBox(height: 13),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  icon: Icons.local_fire_department,
                  title: 'Calories',
                  value: '$calories',
                  unit: 'kcal',
                  color: const Color(0xFFFFA76B),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatCard(
                  icon: Icons.timer,
                  title: 'Time',
                  value: '$minutes',
                  unit: 'minutes',
                  color: lime,
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          const SectionHeading(
            title: 'WEEKLY ACTIVITY',
            subtitle: 'Illustrative activity overview',
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: cardDecoration(),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                ActivityBar(day: 'MON', height: 55),
                ActivityBar(day: 'TUE', height: 85),
                ActivityBar(day: 'WED', height: 65),
                ActivityBar(day: 'THU', height: 105),
                ActivityBar(day: 'FRI', height: 72),
                ActivityBar(day: 'SAT', height: 90),
                ActivityBar(day: 'SUN', height: 42),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ActivityBar extends StatelessWidget {
  final String day;
  final double height;

  const ActivityBar({
    super.key,
    required this.day,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 17,
          height: height,
          decoration: BoxDecoration(
            color: lime,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(height: 9),
        Text(
          day,
          style: const TextStyle(
            color: muted,
            fontSize: 9,
          ),
        ),
      ],
    );
  }
}

// ================= PROFILE =================

class ProfileScreen extends StatelessWidget {
  final String name;
  final int goal;
  final ValueChanged<String> onNameChanged;
  final ValueChanged<int> onGoalChanged;

  const ProfileScreen({
    super.key,
    required this.name,
    required this.goal,
    required this.onNameChanged,
    required this.onGoalChanged,
  });

  void editName(BuildContext context) {
    final controller = TextEditingController(text: name);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: panel,
          title: const Text('Edit profile name'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: 'Enter your name',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  onNameChanged(controller.text.trim());
                }
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          const SmallLabel('YOUR ACCOUNT'),
          const SizedBox(height: 9),
          const Text(
            'Profile',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: cardDecoration(),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 43,
                  backgroundColor: lime,
                  child: Text(
                    name.isEmpty ? 'U' : name[0].toUpperCase(),
                    style: const TextStyle(
                      color: bg,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(height: 13),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'FITPULSE MEMBER',
                  style: TextStyle(
                    color: lime,
                    fontSize: 9,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 15),
                OutlinedButton.icon(
                  onPressed: () => editName(context),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit profile'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const SectionHeading(
            title: 'FITNESS SETTINGS',
            subtitle: 'Personalize your goals',
          ),
          const SizedBox(height: 13),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Weekly workout goal',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 7),
                Text(
                  '$goal workouts per week',
                  style: const TextStyle(color: lime),
                ),
                Slider(
                  value: goal.toDouble(),
                  min: 1,
                  max: 14,
                  divisions: 13,
                  activeColor: lime,
                  onChanged: (value) {
                    onGoalChanged(value.round());
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const SectionHeading(
            title: 'ABOUT FITPULSE',
            subtitle: 'Your everyday fitness companion',
          ),
          const SizedBox(height: 13),
          const InfoTile(
            icon: Icons.favorite_outline,
            title: 'Healthier lifestyle',
            subtitle: 'Build healthy habits every day',
          ),
          const SizedBox(height: 10),
          const InfoTile(
            icon: Icons.verified_outlined,
            title: 'FitPulse',
            subtitle: 'Version 1.0.0',
          ),
        ],
      ),
    );
  }
}

// ================= REUSABLE UI =================

class PageContainer extends StatelessWidget {
  final Widget child;

  const PageContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
      child: child,
    );
  }
}

class SmallLabel extends StatelessWidget {
  final String text;

  const SmallLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: lime,
        fontSize: 10,
        fontWeight: FontWeight.w900,
        letterSpacing: 1.8,
      ),
    );
  }
}

class SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;

  const SectionHeading({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.1,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(
            color: muted,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String unit;
  final Color color;

  const StatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.unit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 21),
          const SizedBox(height: 13),
          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            unit,
            style: const TextStyle(
              color: muted,
              fontSize: 9,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const InfoTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(),
      child: Row(
        children: [
          Icon(icon, color: lime),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right,
            color: muted,
          ),
        ],
      ),
    );
  }
}

BoxDecoration cardDecoration() {
  return BoxDecoration(
    color: panel,
    borderRadius: BorderRadius.circular(21),
    border: Border.all(
      color: Colors.white.withValues(alpha: 0.055),
    ),
  );
}
