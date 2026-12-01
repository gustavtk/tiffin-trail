import 'package:flutter/material.dart';

import '../data/restaurants.dart';
import '../theme.dart';
import '../widgets/restaurant_card.dart';

class SearchTab extends StatefulWidget {
  const SearchTab({
    super.key,
    required this.favourites,
    required this.onToggleFavourite,
  });

  final Set<String> favourites;
  final ValueChanged<String> onToggleFavourite;

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // search by name, cuisine or address, ignoring capital letters
    final query = _query.trim().toLowerCase();
    final results = restaurants.where((r) {
      return r.name.toLowerCase().contains(query) ||
          r.cuisine.toLowerCase().contains(query) ||
          r.address.toLowerCase().contains(query);
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: TextField(
            key: const Key('searchField'),
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search name, cuisine or area',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    ),
            ),
          ),
        ),
        Expanded(
          child: results.isEmpty
              ? const Center(
                  child: Text(
                    'No restaurants found',
                    style: TextStyle(color: AppColors.grey),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    final restaurant = results[index];
                    return RestaurantCard(
                      restaurant: restaurant,
                      isFavourite: widget.favourites.contains(restaurant.name),
                      onFavouriteTap: () {
                        widget.onToggleFavourite(restaurant.name);
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}
