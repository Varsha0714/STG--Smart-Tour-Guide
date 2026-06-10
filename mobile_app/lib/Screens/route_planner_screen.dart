import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class RoutePlannerScreen extends StatefulWidget {
  const RoutePlannerScreen({super.key});
  @override
  State<RoutePlannerScreen> createState() => _RoutePlannerScreenState();
}

class _RoutePlannerScreenState extends State<RoutePlannerScreen> {
  final _originCtrl = TextEditingController();
  final _destCtrl   = TextEditingController();
  List<dynamic> _options = [];
  bool _loading = false;

  Future<void> _planRoute() async {
    setState(() { _loading = true; _options = []; });
    try {
      final uri = Uri.parse('http://10.0.2.2:8000/api/v1/routes/plan'
          '?origin=${_originCtrl.text}&destination=${_destCtrl.text}');
      final res = await http.post(uri);
      final data = jsonDecode(res.body);
      setState(() => _options = data['options']);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plan Route'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: _originCtrl,  decoration: const InputDecoration(labelText: 'From', prefixIcon: Icon(Icons.trip_origin), border: OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: _destCtrl,    decoration: const InputDecoration(labelText: 'To',   prefixIcon: Icon(Icons.place),       border: OutlineInputBorder())),
            const SizedBox(height: 16),
            SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: _planRoute, icon: const Icon(Icons.search), label: const Text('Find Routes'))),
            const SizedBox(height: 20),
            if (_loading) const CircularProgressIndicator(),
            Expanded(
              child: ListView.builder(
                itemCount: _options.length,
                itemBuilder: (ctx, i) {
                  final o = _options[i];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.directions_bus)),
                      title: Text(o['type'].toString().toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${o['transport']}  •  ${o['duration_mins']} mins'),
                      trailing: Text('\$${o['cost_usd']}', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary, fontSize: 16)),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}