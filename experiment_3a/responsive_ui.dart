import 'package:flutter/material.dart';

void main() {
  runApp(const ResponsiveExpenseApp());
}

class ResponsiveExpenseApp extends StatelessWidget {
  const ResponsiveExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Expense Tracker',
      home: const ResponsiveHomePage(),
    );
  }
}

class ResponsiveHomePage extends StatelessWidget {
  const ResponsiveHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the screen width using MediaQuery
    double screenWidth = MediaQuery.of(context).size.width;

    // Check whether the screen is large or small
    bool isLargeScreen = screenWidth >= 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Expense Tracker'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isLargeScreen
                  ? 'Expense Dashboard'
                  : 'My Expenses',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Responsive layout using MediaQuery
            isLargeScreen
                ? Row(
                    children: [
                      Expanded(
                        child: expenseCard(
                          'Income',
                          '₹25,000',
                          Icons.account_balance_wallet,
                          Colors.green,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: expenseCard(
                          'Expenses',
                          '₹10,000',
                          Icons.shopping_cart,
                          Colors.red,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: expenseCard(
                          'Savings',
                          '₹15,000',
                          Icons.savings,
                          Colors.blue,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      expenseCard(
                        'Income',
                        '₹25,000',
                        Icons.account_balance_wallet,
                        Colors.green,
                      ),
                      const SizedBox(height: 15),
                      expenseCard(
                        'Expenses',
                        '₹10,000',
                        Icons.shopping_cart,
                        Colors.red,
                      ),
                      const SizedBox(height: 15),
                      expenseCard(
                        'Savings',
                        '₹15,000',
                        Icons.savings,
                        Colors.blue,
                      ),
                    ],
                  ),

            const SizedBox(height: 30),

            Text(
              'Screen Width: ${screenWidth.toStringAsFixed(0)} px',
              style: const TextStyle(
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              isLargeScreen
                  ? 'Large screen layout'
                  : 'Small screen layout',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget expenseCard(
    String title,
    String amount,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 35,
            color: color,
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                amount,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}