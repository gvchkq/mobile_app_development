import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class CalcScreen extends StatefulWidget {
  final double? windKmh; // скорость ветра с главного экрана (может быть null)

  const CalcScreen({super.key, this.windKmh});

  @override
  State<CalcScreen> createState() => _CalcScreenState();
}

class _CalcScreenState extends State<CalcScreen> {
  final _controller = TextEditingController();
  final Box _box = Hive.box('calc_history');
  bool _msToKmh = true; // true: м/с -> км/ч, false: км/ч -> м/с
  String _result = '';

  @override
  void initState() {
    super.initState();
    if (widget.windKmh != null) {
      _msToKmh = false;
      _controller.text = widget.windKmh.toString();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _calculate() {
    final value = double.tryParse(_controller.text.replaceAll(',', '.'));
    if (value == null) {
      setState(() => _result = 'Введите число');
      return;
    }
    final String text;
    if (_msToKmh) {
      text = '$value м/с = ${(value * 3.6).toStringAsFixed(2)} км/ч';
    } else {
      text = '$value км/ч = ${(value / 3.6).toStringAsFixed(2)} м/с';
    }
    setState(() => _result = text);
    _box.add(text);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Конвертер скорости ветра')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('м/с → км/ч')),
                ButtonSegment(value: false, label: Text('км/ч → м/с')),
              ],
              selected: {_msToKmh},
              onSelectionChanged: (s) => setState(() => _msToKmh = s.first),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Скорость',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _calculate, child: const Text('Посчитать')),
            const SizedBox(height: 12),
            Text(_result, style: Theme.of(context).textTheme.titleLarge),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('История расчётов',
                  style: TextStyle(fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: () => _box.clear(),
                  child: const Text('Очистить'),
                ),
              ],
            ),
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: _box.listenable(),
                builder: (context, Box box, _) {
                  final items = box.values.toList().reversed.toList();
                  return ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (_, i) => ListTile(title: Text(items[i].toString())),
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

          
