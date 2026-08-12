import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/property_providers.dart';

class PortfolioSearchBar extends ConsumerStatefulWidget {
  const PortfolioSearchBar({super.key});

  @override
  ConsumerState<PortfolioSearchBar> createState() =>
      _PortfolioSearchBarState();
}

class _PortfolioSearchBarState extends ConsumerState<PortfolioSearchBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: (value) {
        ref.read(searchQueryProvider.notifier).state = value;
        setState(() {});
      },
      decoration: InputDecoration(
        hintText: 'Search by name, address, or tenant...',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _controller.clear();
                  ref.read(searchQueryProvider.notifier).state = '';
                  setState(() {});
                },
              ),
      ),
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
    );
  }
}
