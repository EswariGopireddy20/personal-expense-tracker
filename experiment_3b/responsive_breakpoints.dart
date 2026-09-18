import 'package:flutter/material.dart';

void main() {
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Expense Tracker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const ResponsiveHomePage(),
    );
  }
}

class ResponsiveHomePage extends StatefulWidget {
  const ResponsiveHomePage({super.key});

  @override
  State<ResponsiveHomePage> createState() => _ResponsiveHomePageState();
}

class _ResponsiveHomePageState extends State<ResponsiveHomePage> {
  int selectedIndex = 0;

  final List<String> pages = [
    'Home',
    'Add Expense',
    'Reports',
    'Profile',
  ];

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double screenWidth = constraints.maxWidth;

        // Mobile layout
        if (screenWidth < 600) {
          return buildMobileLayout();
        }

        // Tablet layout
        if (screenWidth < 1000) {
          return buildTabletLayout();
        }

        // Desktop layout
        return buildDesktopLayout();
      },
    );
  }

  // ---------------------------------------------------------
  // MOBILE LAYOUT
  // ---------------------------------------------------------

  Widget buildMobileLayout() {
    return Scaffold(
      appBar: AppBar(
        title: Text(pages[selectedIndex]),
      ),
      body: buildMainContent(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: changePage,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle),
            label: 'Add',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Reports',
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

  // ---------------------------------------------------------
  // TABLET LAYOUT
  // ---------------------------------------------------------

  Widget buildTabletLayout() {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: selectedIndex,
            onDestinationSelected: changePage,
            labelType: NavigationRailLabelType.all,
            leading: const Padding(
              padding: EdgeInsets.only(bottom: 20),
              child: Icon(
                Icons.account_balance_wallet,
                size: 32,
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: Text('Home'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.add_circle_outline),
                selectedIcon: Icon(Icons.add_circle),
                label: Text('Add'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.bar_chart_outlined),
                selectedIcon: Icon(Icons.bar_chart),
                label: Text('Reports'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: Text('Profile'),
              ),
            ],
          ),

          const VerticalDivider(
            width: 1,
          ),

          Expanded(
            child: Scaffold(
              appBar: AppBar(
                title: Text(pages[selectedIndex]),
              ),
              body: buildMainContent(),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // DESKTOP LAYOUT
  // ---------------------------------------------------------

  Widget buildDesktopLayout() {
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 230,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.account_balance_wallet,
                  size: 40,
                ),

                const SizedBox(height: 10),

                const Text(
                  'Expense Tracker',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 35),

                buildDesktopNavigationItem(
                  icon: Icons.home,
                  title: 'Home',
                  index: 0,
                ),

                buildDesktopNavigationItem(
                  icon: Icons.add_circle,
                  title: 'Add Expense',
                  index: 1,
                ),

                buildDesktopNavigationItem(
                  icon: Icons.bar_chart,
                  title: 'Reports',
                  index: 2,
                ),

                buildDesktopNavigationItem(
                  icon: Icons.person,
                  title: 'Profile',
                  index: 3,
                ),
              ],
            ),
          ),

          const VerticalDivider(
            width: 1,
          ),

          Expanded(
            child: Scaffold(
              appBar: AppBar(
                title: Text(
                  pages[selectedIndex],
                ),
              ),
              body: buildMainContent(),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // DESKTOP NAVIGATION ITEM
  // ---------------------------------------------------------

  Widget buildDesktopNavigationItem({
    required IconData icon,
    required String title,
    required int index,
  }) {
    bool isSelected = selectedIndex == index;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        selected: isSelected,
        leading: Icon(icon),
        title: Text(title),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        onTap: () {
          changePage(index);
        },
      ),
    );
  }

  // ---------------------------------------------------------
  // MAIN CONTENT
  // ---------------------------------------------------------

  Widget buildMainContent() {
    if (selectedIndex == 1) {
      return buildAddExpensePage();
    }

    if (selectedIndex == 2) {
      return buildReportsPage();
    }

    if (selectedIndex == 3) {
      return buildProfilePage();
    }

    return buildHomePage();
  }

  // ---------------------------------------------------------
  // HOME PAGE
  // ---------------------------------------------------------

  Widget buildHomePage() {
    return LayoutBuilder(
      builder: (context, constraints) {
        double width = constraints.maxWidth;

        int cardCount = 1;

        if (width >= 600 && width < 1000) {
          cardCount = 2;
        }

        if (width >= 1000) {
          cardCount = 3;
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'My Expenses',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Track your daily spending easily',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 25),

              // Responsive summary cards
              GridView.count(
                crossAxisCount: cardCount,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 2.5,
                children: [
                  buildSummaryCard(
                    icon: Icons.account_balance_wallet,
                    title: 'Income',
                    amount: '₹20,000',
                    iconColor: Colors.green,
                  ),

                  buildSummaryCard(
                    icon: Icons.money_off,
                    title: 'Expense',
                    amount: '₹8,500',
                    iconColor: Colors.red,
                  ),

                  buildSummaryCard(
                    icon: Icons.savings,
                    title: 'Total Saving',
                    amount: '₹11,500',
                    iconColor: Colors.blue,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                'Recent Expenses',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              buildExpenseItem(
                Icons.restaurant,
                'Food',
                'Lunch',
                '₹250',
              ),

              buildExpenseItem(
                Icons.directions_bus,
                'Transport',
                'Bus fare',
                '₹100',
              ),

              buildExpenseItem(
                Icons.shopping_bag,
                'Shopping',
                'Stationery',
                '₹350',
              ),
            ],
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------
  // SUMMARY CARD
  // ---------------------------------------------------------

  Widget buildSummaryCard({
    required IconData icon,
    required String title,
    required String amount,
    required Color iconColor,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: iconColor,
              size: 32,
            ),

            const SizedBox(height: 8),

            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              amount,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // EXPENSE ITEM
  // ---------------------------------------------------------

  Widget buildExpenseItem(
    IconData icon,
    String category,
    String description,
    String amount,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(icon),
        ),
        title: Text(
          category,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(description),
        trailing: Text(
          '- $amount',
          style: const TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // ADD EXPENSE PAGE
  // ---------------------------------------------------------

  Widget buildAddExpensePage() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.add_circle,
              size: 70,
            ),

            const SizedBox(height: 20),

            const Text(
              'Add Expense',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'This screen will be used to add a new expense.',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {},
              child: const Text('Add New Expense'),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // REPORTS PAGE
  // ---------------------------------------------------------

  Widget buildReportsPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.bar_chart,
            size: 70,
          ),

          const SizedBox(height: 20),

          const Text(
            'Expense Reports',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'View your spending reports here.',
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // PROFILE PAGE
  // ---------------------------------------------------------

  Widget buildProfilePage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 45,
            child: Icon(
              Icons.person,
              size: 50,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'My Profile',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Personal Expense Tracker User',
          ),
        ],
      ),
    );
  }
}