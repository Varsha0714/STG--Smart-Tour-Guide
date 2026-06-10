import 'package:flutter/material.dart';
import 'route_planner_screen.dart';
import 'explore_screen.dart';
import 'itinerary_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const _HomeTab(),
    const ExploreScreen(),
    const ItineraryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined),     selectedIcon: Icon(Icons.home),     label: 'Home'),
          NavigationDestination(icon: Icon(Icons.explore_outlined),  selectedIcon: Icon(Icons.explore),  label: 'Explore'),
          NavigationDestination(icon: Icon(Icons.map_outlined),      selectedIcon: Icon(Icons.map),      label: 'Itinerary'),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Text('Where to next?', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            // Search bar
            Container(
              decoration: BoxDecoration(
                color: color.surfaceVariant,
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: Icon(Icons.search, color: color.primary),
                title: const Text('Search destination...'),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RoutePlannerScreen())),
              ),
            ),
            const SizedBox(height: 28),
            // Quick actions
            Text('Quick Actions', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Row(children: [
              _QuickAction(icon: Icons.route,       label: 'Plan Route',  color: color.primaryContainer, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RoutePlannerScreen()))),
              const SizedBox(width: 12),
              _QuickAction(icon: Icons.explore,     label: 'Explore',     color: color.secondaryContainer, onTap: () {}),
              const SizedBox(width: 12),
              _QuickAction(icon: Icons.calculate,   label: 'Cost Est.',   color: color.tertiaryContainer, onTap: () {}),
            ]),
            const SizedBox(height: 28),
            // Trending destinations
            Text('Trending Destinations', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  _DestinationCard(city: 'Paris',     country: 'France',  emoji: '🗼', color: Color(0xFFE8F4FD)),
                  _DestinationCard(city: 'Tokyo',     country: 'Japan',   emoji: '⛩️', color: Color(0xFFFDE8F4)),
                  _DestinationCard(city: 'Barcelona', country: 'Spain',   emoji: '🏖️', color: Color(0xFFE8FDE8)),
                  _DestinationCard(city: 'New York',  country: 'USA',     emoji: '🗽', color: Color(0xFFFDF4E8)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _QuickAction({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)),
          child: Column(
            children: [
              Icon(icon, size: 28),
              const SizedBox(height: 6),
              Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500), textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

class _DestinationCard extends StatelessWidget {
  final String city, country, emoji;
  final Color color;
  const _DestinationCard({required this.city, required this.country, required this.emoji, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 40)),
          const Spacer(),
          Text(city,    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(country, style: TextStyle(fontSize: 13, color: Colors.grey[600])),
        ],
      ),
    );
  }
}