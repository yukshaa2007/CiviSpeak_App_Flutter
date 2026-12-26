import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const CiviSpeakApp());
}

class CiviSpeakApp extends StatelessWidget {
  const CiviSpeakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CiviSpeak',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2F6B57),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F8F5),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Icon(
                  Icons.forum_rounded,
                  size: 48,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'CiviSpeak',
                style: Theme.of(context).textTheme.headlineLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              Text(
                'Learn public service language with your community.',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),
              _FeatureRow(
                icon: Icons.explore_rounded,
                text: 'Discover language practice opportunities',
              ),
              _FeatureRow(
                icon: Icons.groups_rounded,
                text: 'Connect with relevant participants',
              ),
              _FeatureRow(
                icon: Icons.track_changes_rounded,
                text: 'Follow every request from start to finish',
              ),
              const Spacer(),
              FilledButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(builder: (_) => const MainShell()),
                  );
                },
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Explore CiviSpeak'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 14),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}

class Opportunity {
  const Opportunity({
    required this.title,
    required this.organizer,
    required this.location,
    required this.time,
    required this.language,
    required this.level,
    required this.description,
    required this.icon,
  });

  final String title;
  final String organizer;
  final String location;
  final String time;
  final String language;
  final String level;
  final String description;
  final IconData icon;
}

const _opportunities = [
  Opportunity(
    title: 'Passport office vocabulary',
    organizer: 'Community Learning Centre',
    location: 'Central Library',
    time: 'Today, 5:30 PM',
    language: 'English',
    level: 'Beginner',
    description:
        'Practice common phrases for passport applications, document checks, '
        'and questions at the service counter.',
    icon: Icons.badge_rounded,
  ),
  Opportunity(
    title: 'Healthcare appointment practice',
    organizer: 'Neighbourhood Health Group',
    location: 'Online',
    time: 'Tomorrow, 10:00 AM',
    language: 'Hindi',
    level: 'Intermediate',
    description:
        'Role-play booking appointments, describing symptoms, and understanding '
        'instructions from health workers.',
    icon: Icons.local_hospital_rounded,
  ),
  Opportunity(
    title: 'City services conversation circle',
    organizer: 'Civic Support Volunteers',
    location: 'Town Hall',
    time: 'Saturday, 4:00 PM',
    language: 'English',
    level: 'All levels',
    description:
        'Build confidence asking about permits, waste collection, transport, '
        'and other everyday city services.',
    icon: Icons.account_balance_rounded,
  ),
];

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  final _requests = <Request>[
    Request(opportunity: _opportunities.first, status: RequestStatus.pending),
  ];

  void _addRequest(Opportunity opportunity) {
    setState(() {
      _requests.add(
        Request(opportunity: opportunity, status: RequestStatus.pending),
      );
    });
  }

  void _addPostedOpportunity(Opportunity opportunity) {
    setState(() {
      _requests.add(
        Request(opportunity: opportunity, status: RequestStatus.posted),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      DiscoverScreen(onOpen: _openOpportunity),
      PostScreen(onPublish: _publishOpportunity),
      RequestsScreen(requests: _requests),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle),
            label: 'Post',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'My requests',
          ),
        ],
      ),
    );
  }

  void _openOpportunity(Opportunity opportunity) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => OpportunityDetailScreen(
          opportunity: opportunity,
          onConnect: () {
            _addRequest(opportunity);
            Navigator.of(context).pop();
            setState(() => _index = 2);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Connection request sent')),
            );
          },
        ),
      ),
    );
  }

  void _publishOpportunity(Opportunity opportunity) {
    _addPostedOpportunity(opportunity);
    setState(() => _index = 2);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Opportunity posted')));
  }
}

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({required this.onOpen, super.key});

  final ValueChanged<Opportunity> onOpen;

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = _opportunities.where((item) {
      final haystack = '${item.title} ${item.language} ${item.location}'
          .toLowerCase();
      return haystack.contains(_query.toLowerCase());
    }).toList();

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello, community member',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'What would you like to practice?',
                    style: Theme.of(context).textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    onChanged: (value) => setState(() => _query = value),
                    decoration: const InputDecoration(
                      hintText: 'Search language, service, or location',
                      prefixIcon: Icon(Icons.search_rounded),
                      filled: true,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            sliver: SliverToBoxAdapter(
              child: Text(
                'Popular public services',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: const [
                  _ChipLabel('Passport'),
                  _ChipLabel('Healthcare'),
                  _ChipLabel('City services'),
                  _ChipLabel('Transport'),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
            sliver: SliverToBoxAdapter(
              child: Text(
                'Upcoming opportunities',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            sliver: SliverList.builder(
              itemCount: filtered.length,
              itemBuilder: (_, index) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: OpportunityCard(
                  opportunity: filtered[index],
                  onTap: () => widget.onOpen(filtered[index]),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChipLabel extends StatelessWidget {
  const _ChipLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      side: BorderSide.none,
      backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
    );
  }
}

class OpportunityCard extends StatelessWidget {
  const OpportunityCard({
    required this.opportunity,
    required this.onTap,
    super.key,
  });

  final Opportunity opportunity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  opportunity.icon,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      opportunity.title,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      opportunity.organizer,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _SmallInfo(Icons.schedule, opportunity.time),
                        _SmallInfo(
                          Icons.location_on_outlined,
                          opportunity.location,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}

class _SmallInfo extends StatelessWidget {
  const _SmallInfo(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 4),
        Text(label, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}

class OpportunityDetailScreen extends StatelessWidget {
  const OpportunityDetailScreen({
    required this.opportunity,
    required this.onConnect,
    super.key,
  });

  final Opportunity opportunity;
  final VoidCallback onConnect;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Opportunity details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  opportunity.icon,
                  size: 40,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 18),
                Text(
                  opportunity.title,
                  style: Theme.of(context).textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Text(opportunity.organizer),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'About this practice',
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(opportunity.description),
          const SizedBox(height: 24),
          _DetailLine(Icons.language, 'Language', opportunity.language),
          _DetailLine(Icons.signal_cellular_alt, 'Level', opportunity.level),
          _DetailLine(Icons.schedule, 'Time', opportunity.time),
          _DetailLine(
            Icons.location_on_outlined,
            'Location',
            opportunity.location,
          ),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: onConnect,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            icon: const Icon(Icons.handshake_rounded),
            label: const Text('Request to connect'),
          ),
        ],
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine(this.icon, this.label, this.value);

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 14),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w600)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

class PostScreen extends StatefulWidget {
  const PostScreen({required this.onPublish, super.key});

  final ValueChanged<Opportunity> onPublish;

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _language = 'English';
  String _level = 'Beginner';

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Post an opportunity',
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              'Share a public service language practice with the community.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Opportunity title',
                hintText: 'e.g. Bus pass application practice',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Location',
                hintText: 'Venue or Online',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _language,
              decoration: const InputDecoration(
                labelText: 'Language',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'English', child: Text('English')),
                DropdownMenuItem(value: 'Hindi', child: Text('Hindi')),
                DropdownMenuItem(value: 'Marathi', child: Text('Marathi')),
              ],
              onChanged: (value) => setState(() => _language = value!),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _level,
              decoration: const InputDecoration(
                labelText: 'Level',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'Beginner', child: Text('Beginner')),
                DropdownMenuItem(
                  value: 'Intermediate',
                  child: Text('Intermediate'),
                ),
                DropdownMenuItem(
                  value: 'All levels',
                  child: Text('All levels'),
                ),
              ],
              onChanged: (value) => setState(() => _level = value!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              minLines: 4,
              maxLines: 6,
              decoration: const InputDecoration(
                labelText: 'What will participants practice?',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _publish,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Publish opportunity'),
            ),
          ],
        ),
      ),
    );
  }

  void _publish() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    widget.onPublish(
      Opportunity(
        title: _titleController.text.trim(),
        organizer: 'You',
        location: _locationController.text.trim(),
        time: 'Date to be confirmed',
        language: _language,
        level: _level,
        description: _descriptionController.text.trim(),
        icon: Icons.groups_rounded,
      ),
    );
    _formKey.currentState?.reset();
    _titleController.clear();
    _locationController.clear();
    _descriptionController.clear();
  }
}

enum RequestStatus { pending, confirmed, posted }

class Request {
  const Request({required this.opportunity, required this.status});

  final Opportunity opportunity;
  final RequestStatus status;
}

class RequestsScreen extends StatelessWidget {
  const RequestsScreen({required this.requests, super.key});

  final List<Request> requests;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'My requests',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            'Follow your connections and posted opportunities.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          if (requests.isEmpty)
            const Center(child: Text('No requests yet'))
          else
            for (final request in requests)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _RequestCard(request: request),
              ),
        ],
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({required this.request});

  final Request request;

  @override
  Widget build(BuildContext context) {
    final status = switch (request.status) {
      RequestStatus.pending => ('Pending', Icons.schedule_rounded),
      RequestStatus.confirmed => ('Confirmed', Icons.check_circle_rounded),
      RequestStatus.posted => ('Published', Icons.public_rounded),
    };

    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    request.opportunity.title,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(status.$2, size: 16),
                      const SizedBox(width: 5),
                      Text(status.$1),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              request.status == RequestStatus.posted
                  ? 'Your opportunity is visible to the community.'
                  : 'The organizer will review your request.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
