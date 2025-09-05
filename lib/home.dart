import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF8E2DE2),
              Color(0xFF4A00E0),
              Colors.white,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.10, 1.0],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            SizedBox(height: 50),
            AppHeader(),
            SizedBox(height: 50),
            AccountCard(),
            SizedBox(height: 50),
            OverviewCard(),
            SizedBox(height: 70),
            BottomMenuRow(),
            BottomActionRow(),
          ],
        ),
      ),
    );
  }
}
class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Padding(
          padding: EdgeInsets.only(left: 20),
          child: Text("Hello :"),
        ),
        Padding(
          padding: EdgeInsets.only(left: 20),
          child: Text("Monica"),
        ),
      ],
    );
  }
}
class AccountCard extends StatelessWidget {
  const AccountCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 10),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Image.network(
            'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d',
            height: 100,
            width: 100,
          ),
        ),
        const SizedBox(width: 30),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "\$1,2112.12",
              style: TextStyle(fontSize: 30),
            ),
            Text(
              'Account',
              style: TextStyle(fontSize: 11),
            ),
          ],
        ),
      ],
    );
  }
}
class OverviewCard extends StatelessWidget {
  const OverviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      margin: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'OverView',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 30),
            Row(
              children: const [
                Text("Income"),
                Spacer(),
                Text("Expenses"),
              ],
            ),
            const SizedBox(height: 30),
            Row(
              children: const [
                Text("\$2.1646.22"),
                Spacer(),
                Text("\$1.553.12"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BottomMenuRow extends StatelessWidget {
  const BottomMenuRow({super.key});

  Widget _buildMenuItem(IconData icon, String label, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 2)),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 10),
            Text(label),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildMenuItem(Icons.home, "Home", Colors.deepPurple),
        _buildMenuItem(Icons.person, "Profile", Colors.blue),
        _buildMenuItem(Icons.settings, "Settings", Colors.green),
      ],
    );
  }
}
class BottomActionRow extends StatelessWidget {
  const BottomActionRow({super.key});

  Widget _buildActionItem(String label) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 4)),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [Text(label)],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildActionItem("Request money"),
        _buildActionItem("Send money"),
      ],
    );
  }
}
