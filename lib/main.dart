import 'package:flutter/material.dart';

void main() {
  runApp(const RealEstateCRMApp());
}

enum UserRole { agent, manager, admin, customer, marketing }

const roleNames = {
  UserRole.agent: 'Agent',
  UserRole.manager: 'Manager',
  UserRole.admin: 'Admin',
  UserRole.customer: 'Customer',
  UserRole.marketing: 'Marketing',
};

const roleShortNames = {
  UserRole.agent: 'Agent',
  UserRole.manager: 'Manager',
  UserRole.admin: 'Admin',
  UserRole.customer: 'Buyer',
  UserRole.marketing: 'Marketing',
};

class RealEstateCRMApp extends StatelessWidget {
  const RealEstateCRMApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RealEstate CRM',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F766E),
          primary: const Color(0xFF0F766E),
          secondary: const Color(0xFF2DD4BF),
          tertiary: const Color(0xFFF59E0B),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F7F9),
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  UserRole _selectedRole = UserRole.agent;
  bool _obscurePassword = true;
  final TextEditingController _userIdController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _submit() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => HomeShell(role: _selectedRole),
      ),
    );
  }

  Widget _buildRoleSelector(UserRole role) {
    final bool selected = _selectedRole == role;
    return ChoiceChip(
      label: Text(roleShortNames[role]!),
      selected: selected,
      selectedColor: Theme.of(context).colorScheme.primary,
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        color: selected ? Colors.white : Colors.black87,
        fontWeight: FontWeight.w600,
      ),
      side: BorderSide(
        color: selected
            ? Theme.of(context).colorScheme.primary
            : Colors.grey.shade300,
      ),
      onSelected: (_) {
        setState(() {
          _selectedRole = role;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.home_work,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'RealEstate CRM',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              const Text(
                'Sign in to your RealEstate CRM account',
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: UserRole.values.map(_buildRoleSelector).toList(),
              ),
              const SizedBox(height: 28),
              const Text('User ID', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextField(
                controller: _userIdController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Email or phone',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Password', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  filled: true,
                  fillColor: Colors.white,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _submit,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text('Log In'),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: const Text('Forgot password'),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Contact support'),
                  ),
                ],
              ),
              const Spacer(),
              const Center(
                child: Text(
                  'By continuing you agree to our Privacy Policy and Terms.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeShell extends StatefulWidget {
  final UserRole role;
  const HomeShell({super.key, required this.role});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  void _onTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardScreen(role: widget.role),
      KanbanScreen(role: widget.role),
      const TicketsScreen(),
      const SearchScreen(),
      ProfileScreen(role: widget.role),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.black54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.view_kanban), label: 'Deals'),
          BottomNavigationBarItem(icon: Icon(Icons.support_agent), label: 'Tickets'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('New lead'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class DashboardScreen extends StatelessWidget {
  final UserRole role;
  const DashboardScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    final bool showTeamSummary = role == UserRole.manager;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        title: const Text('Dashboard', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.notifications_none),
                Positioned(
                  right: 0,
                  top: 2,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                    child: const Center(
                      child: Text('3', style: TextStyle(color: Colors.white, fontSize: 10)),
                    ),
                  ),
                ),
              ],
            ),
            onPressed: () {},
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(child: Icon(Icons.person_2)),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListView(
            children: [
              const SizedBox(height: 8),
              Text(
                'Welcome back, ${roleNames[role]}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              const Text('Your recent deal activity and AI suggestions are ready.'),
              const SizedBox(height: 20),
              if (showTeamSummary) ...[
                _SummaryCard(
                  title: 'Team pipeline',
                  value: '\u001F4B0 12.8M',
                  subtitle: '5 deals overdue',
                  color: const Color(0xFF0F766E),
                ),
                const SizedBox(height: 12),
                _SummaryCard(
                  title: 'Overdue follow-ups',
                  value: '8 items',
                  subtitle: '2 hot leads waiting',
                  color: const Color(0xFF9333EA),
                ),
                const SizedBox(height: 12),
              ],
              Row(
                children: [
                  Expanded(
                    child: _MiniMetric(
                      label: 'Open deals',
                      value: '24',
                      icon: Icons.developer_board,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _MiniMetric(
                      label: 'AI suggestions',
                      value: '3 ready',
                      icon: Icons.smart_toy,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text('Today’s highlights', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              const _PriorityWidget(),
              const SizedBox(height: 12),
              const _RecentActivityStrip(),
              const SizedBox(height: 20),
              const Text('Kanban preview', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              SizedBox(
                height: 380,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: sampleColumns.map((column) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: KanbanColumn(column: column),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 28),
              const Text('AI suggested tasks', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  _ActionChip(label: 'Generate Reply Draft', primary: true),
                  _ActionChip(label: 'Schedule Follow-up for Jun 12'),
                  _ActionChip(label: 'Mark as Won'),
                  _ActionChip(label: 'Create Ticket'),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class KanbanScreen extends StatelessWidget {
  final UserRole role;
  const KanbanScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    final bool showLeadSource = role == UserRole.marketing;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        title: const Text('Deals', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Deals pipeline', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  Row(
                    children: [
                      IconButton(onPressed: () {}, icon: const Icon(Icons.filter_list)),
                      IconButton(onPressed: () {}, icon: const Icon(Icons.tune)),
                    ],
                  ),
                ],
              ),
              if (showLeadSource) ...[
                const SizedBox(height: 12),
                const _CampaignCard(),
              ],
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: sampleColumns.map((column) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: KanbanColumn(column: column),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TicketsScreen extends StatelessWidget {
  const TicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        title: const Text('Tickets', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.filter_list)),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListView(
            children: [
              const SizedBox(height: 14),
              Row(
                children: const [
                  _StatusChip(label: 'All', color: Colors.blue),
                  SizedBox(width: 8),
                  _StatusChip(label: 'Critical', color: Color(0xFFDC2626)),
                  SizedBox(width: 8),
                  _StatusChip(label: 'High', color: Color(0xFFF97316)),
                  SizedBox(width: 8),
                  _StatusChip(label: 'Medium', color: Color(0xFFFBBF24)),
                  SizedBox(width: 8),
                  _StatusChip(label: 'Low', color: Colors.grey),
                ],
              ),
              const SizedBox(height: 18),
              const Text('AI-priority sort', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _PriorityBadge(label: 'Critical', count: 2, color: Color(0xFFDC2626)),
                  _PriorityBadge(label: 'High', count: 4, color: Color(0xFFF97316)),
                  _PriorityBadge(label: 'Medium', count: 3, color: Color(0xFFFBBF24)),
                  _PriorityBadge(label: 'Low', count: 1, color: Colors.grey),
                ],
              ),
              const SizedBox(height: 18),
              ...sampleTickets.map((ticket) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TicketCard(ticket: ticket),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 26),
              const Text('Quick search', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search name, company, property',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 22),
              const Text('Recent searches', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              const _SearchHistoryTile(label: 'Nina Torres - Maple Ave. condo'),
              const _SearchHistoryTile(label: 'West End portfolio update'),
              const _SearchHistoryTile(label: 'Schedule June 15 visit'),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  final UserRole role;
  const ProfileScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListView(
            children: [
              const SizedBox(height: 16),
              Row(
                children: [
                  const CircleAvatar(radius: 30, child: Icon(Icons.person)),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(roleNames[role]!, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      const Text('realestate.agent@example.com'),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Role overview', style: TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 12),
                      Text('Access level: ${roleNames[role]}'),
                      const SizedBox(height: 8),
                      if (role == UserRole.admin) ...[
                        const Text('System notifications: 5'),
                        const SizedBox(height: 8),
                        const Text('Role management available in settings.'),
                      ] else if (role == UserRole.customer) ...[
                        const Text('View-only access to your open deals and messages.'),
                      ] else ...[
                        const Text('Dashboard and deal workflow access enabled.'),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text('Settings', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              const ListTile(
                leading: Icon(Icons.lock_outline),
                title: Text('Security'),
                trailing: Icon(Icons.chevron_right),
              ),
              const ListTile(
                leading: Icon(Icons.notifications),
                title: Text('Notifications'),
                trailing: Icon(Icons.chevron_right),
              ),
              const ListTile(
                leading: Icon(Icons.help_outline),
                title: Text('Help & support'),
                trailing: Icon(Icons.chevron_right),
              ),
              if (role == UserRole.admin) ...[
                const SizedBox(height: 16),
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Admin actions', style: TextStyle(fontWeight: FontWeight.w700)),
                        SizedBox(height: 12),
                        Text('Manage user roles and system notifications for the platform.'),
                        SizedBox(height: 12),
                        Chip(label: Text('Role management')),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 18),
              FilledButton.tonal(
                onPressed: () {},
                child: const Text('Sign out'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DealDetailScreen extends StatelessWidget {
  final DealCardData deal;
  const DealDetailScreen({super.key, required this.deal});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text('${deal.name} — ${deal.company}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.phone)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.message)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
          ],
          bottom: TabBar(
            isScrollable: true,
            labelColor: Colors.black,
            indicatorColor: Theme.of(context).colorScheme.primary,
            tabs: const [
              Tab(text: 'Overview'),
              Tab(text: 'Timeline'),
              Tab(text: 'Activities'),
              Tab(text: 'Tickets'),
            ],
          ),
        ),
        body: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(deal.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                      PriorityPill(label: deal.priority, color: deal.priorityColor),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(deal.company, style: const TextStyle(color: Colors.black54)),
                      const SizedBox(width: 8),
                      const Icon(Icons.circle, size: 6, color: Colors.black38),
                      const SizedBox(width: 8),
                      Text(deal.value, style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Wrap(
                        spacing: 8,
                        children: [
                          Chip(label: Text(deal.source)),
                          Chip(label: Text(deal.campaign)),
                        ],
                      ),
                      const Text('Assigned to Maya'),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 0),
            Expanded(
              child: TabBarView(
                children: [
                  _DealOverview(deal: deal),
                  _DealTimeline(deal: deal),
                  _DealActivities(deal: deal),
                  _DealTickets(deal: deal),
                ],
              ),
            ),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {},
                      child: const Text('Generate Reply Draft'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('Create Ticket'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DealOverview extends StatelessWidget {
  final DealCardData deal;
  const _DealOverview({required this.deal});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Deal summary', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        const SizedBox(height: 12),
        Text(deal.summary),
        const SizedBox(height: 18),
        const Text('Property', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        const Text('742 Pine Street • 3 bed • 2 bath • 2,100 sq ft'),
        const SizedBox(height: 18),
        const Text('Attachments', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _AttachmentTile(label: 'Proposal.pdf')),
            const SizedBox(width: 10),
            Expanded(child: _AttachmentTile(label: 'Floorplan.jpg')),
          ],
        ),
      ],
    );
  }
}

class _DealTimeline extends StatelessWidget {
  final DealCardData deal;
  const _DealTimeline({required this.deal});

  @override
  Widget build(BuildContext context) {
    final items = timelineItems;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Today', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        const SizedBox(height: 12),
        ...items.map((item) => _TimelineItemTile(item: item)),
      ],
    );
  }
}

class _DealActivities extends StatelessWidget {
  final DealCardData deal;
  const _DealActivities({required this.deal});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Activities', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
            Icon(Icons.add_circle_outline),
          ],
        ),
        const SizedBox(height: 16),
        ...deal.activities.map((activity) => ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              tileColor: Colors.white,
              title: Text(activity.title),
              subtitle: Text(activity.detail),
              trailing: Text(activity.time),
            )),
      ],
    );
  }
}

class _DealTickets extends StatelessWidget {
  final DealCardData deal;
  const _DealTickets({required this.deal});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: deal.tickets.map((ticket) {
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ListTile(
            title: Text(ticket.title),
            subtitle: Text('Assigned to ${ticket.assignedTo} • ${ticket.status}'),
            trailing: PriorityPill(label: ticket.priority, color: ticket.priorityColor),
          ),
        );
      }).toList(),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final Color color;

  const _SummaryCard({required this.title, required this.value, required this.subtitle, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      color: color.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: color, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(value, style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(subtitle, style: TextStyle(color: color.withValues(alpha: 0.85))),
          ],
        ),
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _MiniMetric({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(10),
            child: Icon(icon, color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 6),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
            ],
          ),
        ],
      ),
    );
  }
}

class _PriorityWidget extends StatelessWidget {
  const _PriorityWidget();

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('High Priority notifications', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            ...priorityItems.map((item) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(backgroundColor: item.color.withValues(alpha: 0.18), child: Icon(item.icon, color: item.color)),
                  title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(item.detail),
                  trailing: Text(item.time, style: const TextStyle(color: Colors.black45)),
                )),
          ],
        ),
      ),
    );
  }
}

class _RecentActivityStrip extends StatelessWidget {
  const _RecentActivityStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: recentActivities.map((activity) {
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Container(
                width: 180,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(activity.icon, size: 18, color: Colors.black54),
                    const SizedBox(height: 8),
                    Text(activity.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(activity.time, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class KanbanColumn extends StatelessWidget {
  final KanbanColumnData column;
  const KanbanColumn({super.key, required this.column});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 12, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(column.title, style: const TextStyle(fontWeight: FontWeight.w700)),
              Text('${column.cards.length}', style: const TextStyle(color: Colors.black54)),
            ],
          ),
          const SizedBox(height: 6),
          if (column.cards.isEmpty)
            Expanded(
              child: Center(
                child: Text('No deals in this stage', style: TextStyle(color: Colors.grey.shade600)),
              ),
            )
          else
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return DealPreviewCard(deal: column.cards[index]);
                },
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemCount: column.cards.length,
              ),
            ),
        ],
      ),
    );
  }
}

class DealPreviewCard extends StatelessWidget {
  final DealCardData deal;
  const DealPreviewCard({super.key, required this.deal});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => DealDetailScreen(deal: deal))),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    deal.name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                PriorityPill(label: deal.priority, color: deal.priorityColor),
              ],
            ),
            const SizedBox(height: 6),
            Text('${deal.company} • ${deal.value}', style: const TextStyle(color: Colors.black54, fontSize: 12)),
            const SizedBox(height: 10),
            Text(deal.lastActivity, style: const TextStyle(color: Colors.black87, fontSize: 13)),
            const SizedBox(height: 10),
            Row(
              children: deal.sources.map((icon) => Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Icon(icon, size: 16, color: Colors.black54),
                  )).toList(),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(deal.evidence, style: const TextStyle(fontSize: 11, color: Colors.black54)),
                Icon(Icons.bolt, size: 16, color: Theme.of(context).colorScheme.primary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TicketCard extends StatelessWidget {
  final TicketData ticket;
  const TicketCard({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TicketDetailScreen(ticket: ticket))),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(ticket.title, style: const TextStyle(fontWeight: FontWeight.w700))),
                PriorityPill(label: ticket.priority, color: ticket.priorityColor),
              ],
            ),
            const SizedBox(height: 6),
            Text('${ticket.customer} • ${ticket.assignedTo}', style: const TextStyle(color: Colors.black54, fontSize: 13)),
            const SizedBox(height: 10),
            Text(ticket.summary, style: const TextStyle(color: Colors.black87)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SentimentIndicator(label: ticket.sentiment, color: ticket.sentimentColor),
                Text(ticket.lastUpdated, style: const TextStyle(color: Colors.black45, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TicketDetailScreen extends StatelessWidget {
  final TicketData ticket;
  const TicketDetailScreen({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ticket detail'),
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              Text(ticket.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 20)),
              const SizedBox(height: 8),
              Text('Ticket ID ${ticket.id} • ${ticket.status} • ${ticket.lastUpdated}'),
              const SizedBox(height: 14),
              Row(
                children: [
                  PriorityPill(label: ticket.priority, color: ticket.priorityColor),
                  const SizedBox(width: 12),
                  SentimentIndicator(label: ticket.sentiment, color: ticket.sentimentColor),
                ],
              ),
              const SizedBox(height: 18),
              const Text('Issue timeline', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              ...ticket.timeline.map((entry) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(entry.title),
                    subtitle: Text(entry.detail),
                    trailing: Text(entry.time),
                  )),
              const SizedBox(height: 18),
              const Text('AI suggested next action', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Escalate to senior support', style: TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      const Text('Customer expressed urgency and sentiment turned negative in the last response.'),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          FilledButton(onPressed: () {}, child: const Text('Resolve')),
                          const SizedBox(width: 10),
                          OutlinedButton(onPressed: () {}, child: const Text('Assign')),
                        ],
                      ),
                    ],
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

class _ActionChip extends StatelessWidget {
  final String label;
  final bool primary;
  const _ActionChip({required this.label, this.primary = false});

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: primary,
      backgroundColor: primary ? Theme.of(context).colorScheme.primary : Colors.white,
      selectedColor: Theme.of(context).colorScheme.primary,
      labelStyle: TextStyle(color: primary ? Colors.white : Colors.black87),
      side: BorderSide(color: primary ? Colors.transparent : Colors.grey.shade300),
      onSelected: (_) {},
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final Color color;
  const _StatusChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      backgroundColor: color,
    );
  }
}

class _PriorityBadge extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  const _PriorityBadge({required this.label, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text('$count', style: TextStyle(color: color, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class PriorityPill extends StatelessWidget {
  final String label;
  final Color color;
  const PriorityPill({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w700)),
    );
  }
}

class SentimentIndicator extends StatelessWidget {
  final String label;
  final Color color;
  const SentimentIndicator({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
      ],
    );
  }
}

class _SearchHistoryTile extends StatelessWidget {
  final String label;
  const _SearchHistoryTile({required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        title: Text(label),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

class _AttachmentTile extends StatelessWidget {
  final String label;
  const _AttachmentTile({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(child: Text(label, style: const TextStyle(color: Colors.black54))),
    );
  }
}

class _TimelineItemTile extends StatelessWidget {
  final TimelineItem item;
  const _TimelineItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(item.sourceLabel, style: const TextStyle(fontWeight: FontWeight.w700)),
                Text(item.time, style: const TextStyle(color: Colors.black45, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 10),
            Text(item.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(item.snippet, style: const TextStyle(color: Colors.black87)),
            if (item.transcriptExcerpt != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.transcriptExcerpt!),
                    const SizedBox(height: 8),
                    Text('View full transcript', style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
            if (item.hasAudio) ...[
              const SizedBox(height: 12),
              Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.04),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 12),
                    const Icon(Icons.play_arrow, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        height: 10,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text('Transcript available', style: TextStyle(fontSize: 12, color: Colors.black54)),
                    const SizedBox(width: 12),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(label: Text(item.intentLabel), visualDensity: VisualDensity.compact),
                Chip(label: Text(item.suggestedAction), visualDensity: VisualDensity.compact),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Text('AI moved to Negotiation — evidence: email contains \'signed proposal\'', style: TextStyle(fontSize: 12, color: Colors.black54)),
                ),
                SentimentIndicator(label: item.sentiment, color: item.sentimentColor),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class KanbanColumnData {
  final String title;
  final List<DealCardData> cards;
  const KanbanColumnData({required this.title, required this.cards});
}

class DealCardData {
  final String name;
  final String company;
  final String value;
  final String priority;
  final Color priorityColor;
  final String lastActivity;
  final String evidence;
  final List<IconData> sources;
  final String source;
  final String campaign;
  final String summary;
  final List<Activity> activities;
  final List<TicketData> tickets;

  const DealCardData({
    required this.name,
    required this.company,
    required this.value,
    required this.priority,
    required this.priorityColor,
    required this.lastActivity,
    required this.evidence,
    required this.sources,
    required this.source,
    required this.campaign,
    required this.summary,
    required this.activities,
    required this.tickets,
  });
}

class Activity {
  final String title;
  final String detail;
  final String time;
  const Activity({required this.title, required this.detail, required this.time});
}

class TicketData {
  final String id;
  final String title;
  final String customer;
  final String assignedTo;
  final String priority;
  final Color priorityColor;
  final String sentiment;
  final Color sentimentColor;
  final String status;
  final String summary;
  final String lastUpdated;
  final List<TimelineEntry> timeline;
  const TicketData({
    required this.id,
    required this.title,
    required this.customer,
    required this.assignedTo,
    required this.priority,
    required this.priorityColor,
    required this.sentiment,
    required this.sentimentColor,
    required this.status,
    required this.summary,
    required this.lastUpdated,
    required this.timeline,
  });
}

class TimelineEntry {
  final String title;
  final String detail;
  final String time;
  const TimelineEntry({required this.title, required this.detail, required this.time});
}

class TimelineItem {
  final String sourceLabel;
  final String time;
  final String title;
  final String snippet;
  final String? transcriptExcerpt;
  final bool hasAudio;
  final String intentLabel;
  final String suggestedAction;
  final String sentiment;
  final Color sentimentColor;
  const TimelineItem({
    required this.sourceLabel,
    required this.time,
    required this.title,
    required this.snippet,
    this.transcriptExcerpt,
    this.hasAudio = false,
    required this.intentLabel,
    required this.suggestedAction,
    required this.sentiment,
    required this.sentimentColor,
  });
}

final sampleColumns = [
  KanbanColumnData(
    title: 'Lead In',
    cards: [
      DealCardData(
        name: 'Olivia Reed',
        company: 'Summit Homes',
        value: '\u001F4B2 680K',
        priority: 'High',
        priorityColor: const Color(0xFFF97316),
        lastActivity: 'Email received: signed proposal',
        evidence: 'AI moved → Negotiation',
        sources: const [Icons.email, Icons.message, Icons.phone],
        source: 'Email',
        campaign: 'Spring Launch',
        summary: 'Buyer expressed interest in digital brochure and closing window.',
        activities: const [
          Activity(title: 'Email follow-up', detail: 'Proposal shared with client', time: '2h ago'),
          Activity(title: 'Call scheduled', detail: 'Visit confirmed for Jun 12', time: 'Tomorrow'),
        ],
        tickets: const [],
      ),
      DealCardData(
        name: 'Noah Patel',
        company: 'Metro Realty',
        value: '\u001F4B2 1.2M',
        priority: 'Medium',
        priorityColor: const Color(0xFFFBBF24),
        lastActivity: 'WhatsApp message: ask for floor plans',
        evidence: 'AI priority: needs review',
        sources: const [Icons.message, Icons.phone],
        source: 'WhatsApp',
        campaign: 'Downtown Launch',
        summary: 'Interested in 4-bed unit; needs financing breakdown.',
        activities: const [
          Activity(title: 'WhatsApp note', detail: 'Requested HOA details', time: '1d ago'),
        ],
        tickets: const [],
      ),
    ],
  ),
  KanbanColumnData(
    title: 'Contacted',
    cards: [
      DealCardData(
        name: 'Ava Chen',
        company: 'Pacific Estates',
        value: '\u001F4B2 520K',
        priority: 'Critical',
        priorityColor: const Color(0xFFDC2626),
        lastActivity: 'Call logged: agreed to next walkthrough',
        evidence: 'AI moved → Proposal Sent',
        sources: const [Icons.phone, Icons.email],
        source: 'Phone',
        campaign: 'Investor Series',
        summary: 'Client confirmed availability for Friday tour.',
        activities: const [
          Activity(title: 'Call note', detail: 'Confirmed timeline and budget', time: '3h ago'),
        ],
        tickets: const [],
      ),
      DealCardData(
        name: 'Liam Brown',
        company: 'Shelter Partners',
        value: '\u001F4B2 890K',
        priority: 'High',
        priorityColor: const Color(0xFFF97316),
        lastActivity: 'LinkedIn note: proposal shared',
        evidence: 'AI suggested follow-up',
        sources: const [Icons.link],
        source: 'LinkedIn',
        campaign: 'Outbound Q2',
        summary: 'Contacted via LinkedIn after referral from agent.',
        activities: const [
          Activity(title: 'LinkedIn outreach', detail: 'Shared summary deck', time: '5h ago'),
        ],
        tickets: const [],
      ),
    ],
  ),
  KanbanColumnData(
    title: 'Proposal Sent',
    cards: [
      DealCardData(
        name: 'Mia Alvarez',
        company: 'Cove Properties',
        value: '\u001F4B2 1.05M',
        priority: 'Medium',
        priorityColor: const Color(0xFFFBBF24),
        lastActivity: 'Email opened: pricing details',
        evidence: 'AI review flagged',
        sources: const [Icons.email, Icons.phone],
        source: 'Email',
        campaign: 'Lakefront Campaign',
        summary: 'Awaiting signed agreement and financing terms.',
        activities: const [
          Activity(title: 'Proposal sent', detail: 'Pricing and terms shared', time: 'Yesterday'),
        ],
        tickets: const [],
      ),
    ],
  ),
  KanbanColumnData(
    title: 'Negotiation',
    cards: [
      DealCardData(
        name: 'Noah Williams',
        company: 'Oak Avenue LLC',
        value: '\u001F4B2 2.3M',
        priority: 'High',
        priorityColor: const Color(0xFFF97316),
        lastActivity: 'Email received: signed proposal',
        evidence: 'AI moved → Negotiation',
        sources: const [Icons.email, Icons.message],
        source: 'Email',
        campaign: 'Premium Estates',
        summary: 'Signed proposal received; review for closing date.',
        activities: const [
          Activity(title: 'Email update', detail: 'Signed proposal attached', time: 'Jun 8, 2026'),
          Activity(title: 'Call follow-up', detail: 'Discussed closing steps', time: 'Today'),
        ],
        tickets: const [],
      ),
    ],
  ),
  KanbanColumnData(
    title: 'Won/Lost',
    cards: [],
  ),
];

final priorityItems = [
  _PriorityNotification(
    icon: Icons.email,
    title: 'Proposal signed',
    detail: 'Olivia Reed moved to Negotiation',
    time: '10m ago',
    color: const Color(0xFF0F766E),
  ),
  _PriorityNotification(
    icon: Icons.phone,
    title: 'Call missed',
    detail: 'Follow up with Liam Brown',
    time: '30m ago',
    color: const Color(0xFFF97316),
  ),
];

class _PriorityNotification {
  final IconData icon;
  final String title;
  final String detail;
  final String time;
  final Color color;
  const _PriorityNotification({required this.icon, required this.title, required this.detail, required this.time, required this.color});
}

final recentActivities = [
  _ActivityPreview(icon: Icons.phone, title: 'Call', time: '1h ago'),
  _ActivityPreview(icon: Icons.email, title: 'Email', time: '2h ago'),
  _ActivityPreview(icon: Icons.message, title: 'WhatsApp', time: '3h ago'),
  _ActivityPreview(icon: Icons.link, title: 'LinkedIn', time: '4h ago'),
];

class _ActivityPreview {
  final IconData icon;
  final String title;
  final String time;
  const _ActivityPreview({required this.icon, required this.title, required this.time});
}

final sampleTickets = [
  TicketData(
    id: 'TCK-0098',
    title: 'Document upload issue',
    customer: 'Summer Partners',
    assignedTo: 'Riya Patel',
    priority: 'Critical',
    priorityColor: const Color(0xFFDC2626),
    sentiment: 'Angry',
    sentimentColor: const Color(0xFFDC2626),
    status: 'Open',
    summary: 'Customer cannot upload signed contract in portal.',
    lastUpdated: '15m ago',
    timeline: const [
      TimelineEntry(title: 'Customer message', detail: 'Upload failed repeatedly', time: '15m ago'),
      TimelineEntry(title: 'Support note', detail: 'Escalated to engineering', time: '10m ago'),
    ],
  ),
  TicketData(
    id: 'TCK-0112',
    title: 'Invoice clarification',
    customer: 'Cove Properties',
    assignedTo: 'Anika Shah',
    priority: 'High',
    priorityColor: const Color(0xFFF97316),
    sentiment: 'Neutral',
    sentimentColor: Colors.grey,
    status: 'Pending',
    summary: 'Client wants a breakdown of the brokerage fee.',
    lastUpdated: '1h ago',
    timeline: const [
      TimelineEntry(title: 'Ticket created', detail: 'Invoice request submitted', time: '2h ago'),
      TimelineEntry(title: 'Agent note', detail: 'Preparing invoice summary', time: '1h ago'),
    ],
  ),
  TicketData(
    id: 'TCK-0125',
    title: 'Follow-up scheduling',
    customer: 'Oak Avenue LLC',
    assignedTo: 'Maya Iverson',
    priority: 'Medium',
    priorityColor: const Color(0xFFFBBF24),
    sentiment: 'Pleased',
    sentimentColor: const Color(0xFF16A34A),
    status: 'Resolved',
    summary: 'Meeting confirmed for next week with positive response.',
    lastUpdated: 'Yesterday',
    timeline: const [
      TimelineEntry(title: 'Meeting scheduled', detail: 'Confirmed call for Jun 14', time: 'Yesterday'),
      TimelineEntry(title: 'Issue closed', detail: 'Client happy with support', time: 'Yesterday'),
    ],
  ),
];

final timelineItems = [
  const TimelineItem(
    sourceLabel: 'Email',
    time: '10:08 AM',
    title: 'Signed proposal received',
    snippet: 'I have reviewed the contract and attached the signed copy as promised.',
    transcriptExcerpt: 'Agent: Please confirm the closing date... Client: I can sign by Friday.',
    hasAudio: false,
    intentLabel: 'Signed Proposal',
    suggestedAction: 'Schedule closing review',
    sentiment: 'Pleased',
    sentimentColor: Color(0xFF16A34A),
  ),
  const TimelineItem(
    sourceLabel: 'WhatsApp',
    time: '9:22 AM',
    title: 'Shared property photos',
    snippet: 'Here are the updated photos from the walkthrough yesterday.',
    transcriptExcerpt: null,
    hasAudio: false,
    intentLabel: 'View photos',
    suggestedAction: 'Confirm preferences',
    sentiment: 'Neutral',
    sentimentColor: Colors.grey,
  ),
  const TimelineItem(
    sourceLabel: 'Phone',
    time: '8:45 AM',
    title: 'Recorded call note',
    snippet: 'Client expressed urgency and asked to move the closing date sooner.',
    transcriptExcerpt: 'Agent: We can target June 20. Client: That works well, thank you.',
    hasAudio: true,
    intentLabel: 'Schedule Visit',
    suggestedAction: 'Create follow-up task',
    sentiment: 'Pleased',
    sentimentColor: Color(0xFF16A34A),
  ),
];

final dealDetailSample = DealCardData(
  name: 'Noah Williams',
  company: 'Oak Avenue LLC',
  value: '\u001F4B2 2.3M',
  priority: 'High',
  priorityColor: const Color(0xFFF97316),
  lastActivity: 'Email received: signed proposal',
  evidence: 'AI moved → Negotiation',
  sources: const [Icons.email, Icons.message],
  source: 'Email',
  campaign: 'Premium Estates',
  summary: 'Client reviewed the proposal and asked for closing date confirmation. The deal is now moving into negotiation with evidence of signed documents.',
  activities: const [
    Activity(title: 'Call logged', detail: 'Confirmed preferred closing week', time: 'Today • 08:45 AM'),
    Activity(title: 'Email follow-up', detail: 'Sent updated contract summary', time: 'Jun 8, 2026'),
  ],
  tickets: sampleTickets,
);

class _CampaignCard extends StatelessWidget {
  const _CampaignCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Campaign performance', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Lead Source', style: TextStyle(color: Colors.black54)),
                Text('Spring launch', style: TextStyle(fontWeight: FontWeight.w700)),
              ],
            ),
            const SizedBox(height: 14),
            Container(height: 70, decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(16))),
            const SizedBox(height: 12),
            const Text('Overview snapshot: 28 leads, 6 proposals sent, 3 hot follow-ups.'),
          ],
        ),
      ),
    );
  }
}
