import 'package:flutter/material.dart';

import '../data/restaurants.dart';
import '../theme.dart';
import '../widgets/restaurant_card.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({
    super.key,
    required this.username,
    required this.favourites,
    required this.onToggleFavourite,
    required this.onSignOut,
  });

  final String username;
  final Set<String> favourites;
  final ValueChanged<String> onToggleFavourite;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // header: greeting on the left, Sign Out on the top right
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, $username!',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.green,
                      ),
                    ),
                    const Text(
                      'Where are we eating today?',
                      style: TextStyle(color: AppColors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: onSignOut,
                icon: const Icon(Icons.logout, size: 18),
                label: const Text('Sign Out'),
              ),
            ],
          ),
        ),
        // ListView.builder only builds the cards that are near the screen
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            itemCount: restaurants.length,
            itemBuilder: (context, index) {
              final restaurant = restaurants[index];
              return RestaurantCard(
                restaurant: restaurant,
                isFavourite: favourites.contains(restaurant.name),
                onFavouriteTap: () => onToggleFavourite(restaurant.name),
              );
            },
          ),
        ),
      ],
    );
  }
}
