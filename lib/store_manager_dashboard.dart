import 'package:flutter/material.dart';

class StoreManagerDashboard extends StatefulWidget {
  const StoreManagerDashboard({super.key});

  @override
  State<StoreManagerDashboard> createState() => _StoreManagerDashboardState();
}

class _StoreManagerDashboardState extends State<StoreManagerDashboard> {
  final List<Map<String, dynamic>> products = [
    {"name": "Rice Bag 25kg", "qty": 20},
    {"name": "Sugar 1kg", "qty": 5},
    {"name": "Cooking Oil 1L", "qty": 0},
    {"name": "Milk Pack", "qty": 12},
  ];

  String search = "";

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products
        .where((p) => p["name"].toLowerCase().contains(search.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Stock Manager"),
        centerTitle: true,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new stock logic
        },
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSummaryCards(),
            const SizedBox(height: 20),
            _buildSearchBar(),
            const SizedBox(height: 20),
            _buildProductList(filteredProducts),
          ],
        ),
      ),
    );
  }

  // 🔹 Summary Cards
  Widget _buildSummaryCards() {
    int total = products.length;
    int lowStock = products.where((p) => p["qty"] > 0 && p["qty"] <= 5).length;
    int outOfStock = products.where((p) => p["qty"] == 0).length;

    return Row(
      children: [
        _summaryCard("Products", total, Colors.blue),
        _summaryCard("Low Stock", lowStock, Colors.orange),
        _summaryCard("Out", outOfStock, Colors.red),
      ],
    );
  }

  Widget _summaryCard(String title, int value, Color color) {
    return Expanded(
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                value.toString(),
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 6),
              Text(title, style: const TextStyle(fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }

  // 🔍 Search Bar
  Widget _buildSearchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: "Search product...",
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: (value) {
        setState(() => search = value);
      },
    );
  }

  // 📦 Product List
  Widget _buildProductList(List<Map<String, dynamic>> list) {
    return Expanded(
      child: list.isEmpty
          ? const Center(child: Text("No products found"))
          : ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                final product = list[index];
                final qty = product["qty"];

                Color statusColor = qty == 0
                    ? Colors.red
                    : qty <= 5
                    ? Colors.orange
                    : Colors.green;

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: statusColor,
                      child: Text(
                        qty.toString(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(product["name"]),
                    subtitle: Text(
                      qty == 0 ? "Out of Stock" : "Quantity: $qty",
                      style: TextStyle(color: statusColor),
                    ),
                    trailing: const Icon(Icons.edit),
                    onTap: () {
                      // Edit stock logic
                    },
                  ),
                );
              },
            ),
    );
  }
}
