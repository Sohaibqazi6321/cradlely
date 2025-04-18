import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cradlely/app/app.dart';
import 'package:cradlely/features/recovery/controllers/recovery_controller.dart';
import 'package:cradlely/features/recovery/presentation/widgets/activity_card.dart';
import 'package:cradlely/features/recovery/presentation/widgets/content_card.dart';
import 'package:cradlely/features/recovery/presentation/widgets/hydration_tracker.dart';
import 'package:cradlely/features/recovery/presentation/widgets/mood_check_in.dart';
import 'package:cradlely/features/recovery/presentation/widgets/week_indicator.dart';
import 'package:cradlely/core/constants/app_constants.dart';
import 'package:intl/intl.dart';

class RecoveryPage extends ConsumerStatefulWidget {
  const RecoveryPage({super.key});

  @override
  ConsumerState<RecoveryPage> createState() => _RecoveryPageState();
}

class _RecoveryPageState extends ConsumerState<RecoveryPage> {
  @override
  void initState() {
    super.initState();
    // Load dashboard data when the page is first loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadDashboard();
    });
  }

  Future<void> _loadDashboard() async {
    final userId = ref.read(userIdProvider);
    if (userId != null) {
      await ref.read(recoveryControllerProvider.notifier).loadDashboard(userId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dashboardState = ref.watch(recoveryControllerProvider);
    final userId = ref.watch(userIdProvider);

    if (userId == null) {
      // Redirect to onboarding if no user ID
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Please complete onboarding'),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OnboardingPage(),
                    ),
                  );
                },
                child: const Text('Go to Onboarding'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Recovery'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () {
              // TODO: Navigate to calendar/history view
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              // TODO: Navigate to profile/settings
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadDashboard,
        child: dashboardState.isLoading && dashboardState.recoveryPlan == null
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (dashboardState.error != null)
                      Container(
                        padding: const EdgeInsets.all(8.0),
                        margin: const EdgeInsets.only(bottom: 16.0),
                        decoration: BoxDecoration(
                          color: Colors.red.shade100,
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.warning, color: Colors.red),
                            const SizedBox(width: 8.0),
                            Expanded(child: Text(dashboardState.error!)),
                          ],
                        ),
                      ),
                    
                    // Week indicator
                    if (dashboardState.recoveryPlan != null)
                      WeekIndicator(
                        weeksPostpartum: dashboardState.recoveryPlan!.weeksPostpartum,
                        daysPostpartum: dashboardState.recoveryPlan!.daysPostpartum,
                      ),
                    
                    const SizedBox(height: 16.0),
                    
                    // Date
                    Text(
                      DateFormat(AppConstants.dateFormatFull).format(DateTime.now()),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    
                    const SizedBox(height: 24.0),
                    
                    // Today's activities
                    Text(
                      'Today\'s Activities',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    
                    const SizedBox(height: 16.0),
                    
                    // Hydration tracker
                    const HydrationTracker(),
                    
                    const SizedBox(height: 16.0),
                    
                    // Activity cards
                    if (dashboardState.todayActivities.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Text('No activities for today'),
                        ),
                      )
                    else
                      ...dashboardState.todayActivities.map((activity) => 
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: ActivityCard(
                            activity: activity,
                            onCompleted: (completed) {
                              if (completed) {
                                ref.read(recoveryControllerProvider.notifier)
                                    .completeActivity(userId, activity.id);
                              }
                            },
                          ),
                        ),
                      ),
                    
                    const SizedBox(height: 24.0),
                    
                    // Mood check-in
                    Text(
                      'How are you feeling today?',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    
                    const SizedBox(height: 16.0),
                    
                    const MoodCheckIn(),
                    
                    const SizedBox(height: 24.0),
                    
                    // Custom recommendations
                    if (dashboardState.recoveryPlan?.customRecommendations.isNotEmpty ?? false) ...[
                      Text(
                        'Your Recommendations',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      
                      const SizedBox(height: 16.0),
                      
                      ...dashboardState.recoveryPlan!.customRecommendations.map((rec) => 
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Row(
                                children: [
                                  const Icon(Icons.tips_and_updates),
                                  const SizedBox(width: 16.0),
                                  Expanded(child: Text(rec)),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 24.0),
                    ],
                    
                    // Content recommendations
                    Text(
                      'Recommended Content',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    
                    const SizedBox(height: 16.0),
                    
                    if (dashboardState.recommendedContent.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Text('No content recommendations'),
                        ),
                      )
                    else
                      SizedBox(
                        height: 180,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: dashboardState.recommendedContent.length,
                          itemBuilder: (context, index) {
                            return ContentCard(
                              content: dashboardState.recommendedContent[index],
                            );
                          },
                        ),
                      ),
                    
                    const SizedBox(height: 32.0),
                  ],
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Navigate to daily check-in form
        },
        label: const Text('Daily Check-in'),
        icon: const Icon(Icons.add),
      ),
    );
  }
} 