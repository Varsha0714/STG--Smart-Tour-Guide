import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  List<dynamic> _attractions = [];
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() { _loading = true; _error = null; });
    try {
      final res = await http.get(Uri.parse('http://localhost:8000/api/v1/attractions/nearby?destination=Paris'));
      if (res.statusCode == 200) {
        setState(() => _attractions = jsonDecode(res.body)['attractions']);
      } else {
        setState(() => _error = 'Server error: ${res.statusCode}');
      }
    } catch (e) {
      setState(() => _error = 'Failed to load: $e');
    }
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explore'), centerTitle: true),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(_error!, style: const TextStyle(color: Colors.red)),
                  TextButton(onPressed: _load, child: const Text('Retry')),
                ]))
              : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _attractions.length,
              itemBuilder: (ctx, i) {
                final a = _attractions[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: Text(a['rating'].toString())),
                    title: Text(a['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${a['category']}  •  ${a['avg_visit_mins']} mins  •  Best: ${a['best_time']}'),
                    trailing: a['entry_fee_usd'] == 0 ? const Chip(label: Text('Free')) : Text('\$${a['entry_fee_usd']}'),
                  ),
                );
              },
            ),
    );
  }
}