import 'package:flutter/material.dart';

import '../services/meal_api.dart';
import '../widgets/error_view.dart';
import 'meal_list_screen.dart';

/// Bonus: list of areas (countries). Tapping one shows its meals.
class AreaScreen extends StatefulWidget {
  const AreaScreen({super.key});

  @override
  State<AreaScreen> createState() => _AreaScreenState();
}

class _AreaScreenState extends State<AreaScreen> {
  final MealApi _api = MealApi();

  List<String> _areas = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadAreas();
  }

  Future<void> _loadAreas() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final areas = await _api.fetchAreas();
      if (!mounted) return;
      setState(() {
        _areas = areas;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = readableError(e);
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (_isLoading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_errorMessage != null) {
      body = ErrorView(message: _errorMessage!, onRetry: _loadAreas);
    } else {
      body = ListView.separated(
        itemCount: _areas.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final area = _areas[index];
          return ListTile(
            leading: const Icon(Icons.flag_outlined),
            title: Text(area),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MealListScreen(title: '$area food', area: area),
              ),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Browse by country')),
      body: body,
    );
  }
}
