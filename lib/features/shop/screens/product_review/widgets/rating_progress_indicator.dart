import 'package:flutter/material.dart';

import 'progress_indicator_and_rating.dart';

class TOverallProductRating extends StatelessWidget {
  const TOverallProductRating({
    super.key,
    required this.averageRating,
    required this.totalReviews,
    required this.ratingCounts,
  });

  final double averageRating;
  final int totalReviews;
  final Map<int, int> ratingCounts; // keys: 1..5

  @override
  Widget build(BuildContext context) {
    double _ratioFor(int star) {
      if (totalReviews == 0) return 0;
      return (ratingCounts[star] ?? 0) / totalReviews;
    }

    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                averageRating.toStringAsFixed(1),
                style: Theme.of(context).textTheme.displayLarge,
              ),
              const SizedBox(height: 4),
              Text(
                '$totalReviews reviews',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        Expanded(
          flex: 7,
          child: Column(
            children: [
              TRatingProgressIndicator(
                text: '5',
                value: _ratioFor(5),
              ),
              TRatingProgressIndicator(
                text: '4',
                value: _ratioFor(4),
              ),
              TRatingProgressIndicator(
                text: '3',
                value: _ratioFor(3),
              ),
              TRatingProgressIndicator(
                text: '2',
                value: _ratioFor(2),
              ),
              TRatingProgressIndicator(
                text: '1',
                value: _ratioFor(1),
              ),
            ],
          ),
        )
      ],
    );
  }
}
