import 'package:flutter/material.dart';
import '../services/mess_service.dart';
import '../models/mess_menu_model.dart';

class MessMenuScreen extends StatefulWidget {
  const MessMenuScreen({super.key});

  @override
  State<MessMenuScreen> createState() => _MessMenuScreenState();
}

class _MessMenuScreenState extends State<MessMenuScreen> {
  MessMenuModel? data;
  bool isLoading = true;

  final List<String> days = ["Mon","Tue","Wed","Thu","Fri","Sat","Sun"];
  String selectedDay = "Mon";

  @override
  void initState() {
    super.initState();
    loadMenu();
  }

  Future<void> loadMenu() async {
    try {
      final result = await MessService.fetchMenu();
      if (!mounted) return;

      setState(() {
        data = result;
        selectedDay = result.today; // auto select today
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final menu = data!.menu;

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: const Color(0xFF020617),
        elevation: 0,
        title: const Text(
          "Mess Menu",
          style: TextStyle(
            letterSpacing: 1.2,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F172A),
              Color(0xFF020617),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: loadMenu,

            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [

                /// TITLE
                const Text(
                  "Weekly Mess Menu",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                /// DAY DROPDOWN
                _buildDropdown(),

                const SizedBox(height: 20),

                /// MEAL CARDS
                ...menu.keys.map((meal) =>
                    _buildMealCard(meal, menu[meal][selectedDay] ?? "")
                ).toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 🔽 DROPDOWN
  Widget _buildDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButton<String>(
        value: selectedDay,
        dropdownColor: const Color(0xFF1E293B),
        underline: const SizedBox(),
        isExpanded: true,
        iconEnabledColor: Colors.white,

        items: days.map((day) {
          return DropdownMenuItem(
            value: day,
            child: Text(
              day,
              style: const TextStyle(color: Colors.white),
            ),
          );
        }).toList(),

        onChanged: (value) {
          setState(() {
            selectedDay = value!;
          });
        },
      ),
    );
  }

  /// 🧱 MEAL CARD
  Widget _buildMealCard(String meal, String item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// TITLE ROW WITH ICON
          Row(
            children: [
              _mealIcon(meal),
              const SizedBox(width: 8),

              Text(
                meal,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          /// MENU TEXT
          Text(
            item.isNotEmpty ? item : "No menu available",
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  /// 🍽️ ICONS
  Widget _mealIcon(String meal) {
    switch (meal) {
      case "Breakfast":
        return const Icon(Icons.free_breakfast, color: Colors.orange);
      case "Lunch":
        return const Icon(Icons.lunch_dining, color: Colors.green);
      case "Snacks":
        return const Icon(Icons.local_cafe, color: Colors.brown);
      case "Dinner":
        return const Icon(Icons.dinner_dining, color: Colors.purple);
      default:
        return const Icon(Icons.restaurant, color: Colors.white);
    }
  }
}