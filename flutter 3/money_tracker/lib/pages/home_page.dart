import 'package:flutter/material.dart';

const _primary = Color(0xFF1E5EFF);
const _green = Color(0xFF2E9E5B);
const _red = Color(0xFFE53935);

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Data dummy transaksi terbaru (amount negatif = pengeluaran).
  static const _transactions = [
    (icon: Icons.shopping_cart, title: 'Belanja Bulanan', date: 'Hari ini, 10.30', amount: -300000),
    (icon: Icons.restaurant, title: 'Makan Siang', date: 'Kemarin, 12.15', amount: -50000),
    (icon: Icons.work, title: 'Freelance', date: '20 Nov 2026', amount: 500000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        title: const Text('Money Tracker', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [IconButton(icon: const Icon(Icons.notifications), onPressed: () {})],
      ),
      body: ListView(
        children: [
          _header(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Expanded(child: _SummaryCard(label: 'Pemasukan', amount: 2500000, color: _green, icon: Icons.arrow_upward)),
                    SizedBox(width: 12),
                    Expanded(child: _SummaryCard(label: 'Pengeluaran', amount: 700000, color: _red, icon: Icons.arrow_downward)),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Transaksi Terbaru', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    TextButton(onPressed: () {}, child: const Text('Lihat Semua')),
                  ],
                ),
                Card(
                  color: Colors.white,
                  child: Column(
                    children: [
                      for (final t in _transactions)
                        ListTile(
                          leading: Icon(t.icon, color: t.amount < 0 ? _green : Colors.orange),
                          title: Text(t.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(t.date),
                          trailing: Text(
                            '${t.amount < 0 ? '-' : '+'} ${formatRupiah(t.amount.abs())}',
                            style: TextStyle(color: t.amount < 0 ? _red : _green, fontWeight: FontWeight.bold),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      // Menuju halaman tambah transaksi (dibuat pada modul berikutnya).
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            _NavItem(icon: Icons.home, label: 'Beranda', active: true),
            _NavItem(icon: Icons.bar_chart, label: 'Analitik'),
            SizedBox(width: 40),
            _NavItem(icon: Icons.list, label: 'Transaksi'),
            _NavItem(icon: Icons.person_outline, label: 'Profil'),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      color: _primary,
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Halo, Fajar! 👋', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
          const Text('Kelola keuanganmu dengan lebih baik', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 16),
          // Kartu saldo
          Card(
            color: const Color(0xFF3D74FF),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Saldo Saat Ini', style: TextStyle(color: Colors.white70)),
                        const SizedBox(height: 6),
                        Text(
                          formatRupiah(1800000),
                          style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.account_balance_wallet, color: Colors.white, size: 48),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.label, required this.amount, required this.color, required this.icon});

  final String label;
  final int amount;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withValues(alpha: 0.1),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 6),
                Text(label),
              ],
            ),
            const SizedBox(height: 8),
            FittedBox(
              child: Text(formatRupiah(amount), style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.icon, required this.label, this.active = false});

  final IconData icon;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = active ? _primary : Colors.grey;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color),
        Text(label, style: TextStyle(color: color, fontSize: 12)),
      ],
    );
  }
}

/// 1800000 -> "Rp 1.800.000"
String formatRupiah(int value) {
  final digits = value.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+$)'), (_) => '.');
  return 'Rp $digits';
}
