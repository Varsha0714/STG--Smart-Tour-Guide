import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ItineraryScreen extends StatefulWidget {
  const ItineraryScreen({super.key});
  @override
  State<ItineraryScreen> createState() => _ItineraryScreenState();
}

class _ItineraryScreenState extends State<ItineraryScreen> {
  final _destCtrl = TextEditingController(text: 'Paris');
  int _days = 3;
  String _budget = 'mid';
  Map<String, dynamic>? _result;
  bool _loading = false;

  Future<void> _generate() async {
    setState(() { _loading = true; _result = null; });
    try {
      final res = await http.post(
        Uri.parse('http://10.0.2.2:8000/api/v1/itinerary/generate'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'destination': _destCtrl.text, 'days': _days, 'budget_tier': _budget, 'trip_type': 'solo'}),
      );
      setState(() => _result = jsonDecode(res.body));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Itinerary'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(controller: _destCtrl, decoration: const InputDecoration(labelText: 'Destination', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            Row(children: [
              const Text('Days: '),
              Slider(min: 1, max: 10, divisions: 9, value: _days.toDouble(), label: '$_days', onChanged: (v) => setState(() => _days = v.round())),
              Text('$_days'),
            ]),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'budget',  label: Text('Budget')),
                ButtonSegment(value: 'mid',     label: Text('Mid')),
                ButtonSegment(value: 'luxury',  label: Text('Luxury')),
              ],
              selected: {_budget},
              onSelectionChanged: (s) => setState(() => _budget = s.first),
            ),
            const SizedBox(height: 16),
            SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: _generate, icon: const Icon(Icons.auto_awesome), label: const Text('Generate Itinerary'))),
            const SizedBox(height: 20),
            if (_loading) const Center(child: CircularProgressIndicator()),
            if (_result != null) ...[
              Text('Est. total: \$${_result!['estimated_total_usd']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 12),
              ...(_result!['itinerary'] as List).map((day) => ExpansionTile(
                title: Text(day['theme'], style: const TextStyle(fontWeight: FontWeight.w600)),
                children: (day['items'] as List).map((item) => ListTile(
                  leading: Text(item['time'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  title: Text(item['activity']),
                  trailing: Text('\$${item['cost_usd']}'),
                )).toList(),
              )),
            ],
          ],
        ),
      ),
    );
  }
}