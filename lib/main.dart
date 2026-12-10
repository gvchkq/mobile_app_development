import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/cat_cubit.dart';
import 'cubit/cat_state.dart';
import 'requests/api.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => CatCubit(CatApi())..loadCats(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Котики'),
          actions: [
            IconButton(
              onPressed: () => context.read<CatCubit>().loadCats(),
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: BlocBuilder<CatCubit, CatState>(
          builder: (context, state) {
            if (state is CatLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is CatError) {
              return Center(child: Text(state.message));
            }

            if (state is CatLoaded) {
              return GridView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: state.cats.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemBuilder: (context, index) {
                  return Image.network(
                    state.cats[index].url ?? '',
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      print(error);
                      return const Center(
                        child: Icon(Icons.broken_image, size: 40),
                      );
                    },
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}