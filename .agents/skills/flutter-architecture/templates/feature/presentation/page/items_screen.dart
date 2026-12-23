import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:{{package}}/core/app_color/app_color.dart';
import 'package:{{package}}/core/injection/injection_container.dart';
import 'package:{{package}}/feature/{{feature}}/presentation/bloc/items_bloc.dart';
import 'package:{{package}}/feature/{{feature}}/presentation/bloc/items_event.dart';
import 'package:{{package}}/feature/{{feature}}/presentation/bloc/items_state.dart';

class ItemsScreen extends StatelessWidget {
  const ItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<ItemsBloc>()..add(const ItemsLoadRequested()),
      child: const _ItemsView(),
    );
  }
}

class _ItemsView extends StatelessWidget {
  const _ItemsView();

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Items')),
      body: BlocBuilder<ItemsBloc, ItemsState>(
        builder: (context, state) {
          if (state.isLoading && state.items.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.error != null && state.items.isEmpty) {
            return Center(
              child: Text(state.error!, style: TextStyle(color: palette.text)),
            );
          }
          return ListView.builder(
            itemCount: state.items.length,
            itemBuilder: (context, index) {
              final item = state.items[index];
              return ListTile(
                title: Text(item.title, style: TextStyle(color: palette.text)),
              );
            },
          );
        },
      ),
    );
  }
}
