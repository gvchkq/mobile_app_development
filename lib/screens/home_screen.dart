import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/weather_cubit.dart';
import '../cubit/weather_state.dart';
import '../utils/open_link.dart';
import 'calc_screen.dart';
import 'developer_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _cityController = TextEditingController(text: 'Москва');

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  void _search() {
    final city = _cityController.text.trim();
    if (city.isEmpty) return;
    context.read<WeatherCubit>().loadWeather(city);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Погода и ветер'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const DeveloperScreen()),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _cityController,
                    decoration: const InputDecoration(
                      labelText: 'Город',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _search(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _search, child: const Text('Найти')),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<WeatherCubit, WeatherState>(
                builder: (context, state) {
                  final w = state.weather;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (state.loading) const LinearProgressIndicator(),
                      if (state.error != null)
                        Text(state.error!, style: const TextStyle(color: Colors.red)),
                      if (w != null)
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(w.city, style: Theme.of(context).textTheme.headlineSmall),
                                Text(w.description),
                                Text('Температура: ${w.temp} °C'),
                                Text('Ветер: ${w.windKmh} км/ч (${w.windMs.toStringAsFixed(1)} м/с), ${w.windDir}'),
                              ],
                            ),
                          ),
                        ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => CalcScreen(windKmh: w?.windKmh),
                                ),
                              ),
                              child: const Text('Расчёты'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => openWindMap(context),
                              child: const Text('Карта ветров'),
                            ),
                          ),
                        ],
                      ),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('История запросов',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                          TextButton(
                            onPressed: () => context.read<WeatherCubit>().clearHistory(),
                            child: const Text('Очистить'),
                          ),
                        ],
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: state.history.length,
                          itemBuilder: (_, i) {
                            final h = state.history[i];
                            return ListTile(
                              title: Text(h.city),
                              subtitle: Text('${h.temp} °C, ветер ${h.windKmh} км/ч'),
                              trailing: Text(h.time.toString().substring(0, 16)),
                            );
                          },
                        ),
                      ),
                    ],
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