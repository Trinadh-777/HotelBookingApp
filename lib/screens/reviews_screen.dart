import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ReviewsScreen extends StatefulWidget {
  const ReviewsScreen({Key? key}) : super(key: key);

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  final List<Review> _reviews = [
    Review(
      id: '1',
      userName: 'Sarah Johnson',
      userAvatar: 'https://picsum.photos/100/100?random=1',
      rating: 5.0,
      reviewText:
          'Absolutely amazing hotel! The service was exceptional, rooms were spotless, and the location is perfect. Will definitely come back!',
      dateOfStay: DateTime.now().subtract(const Duration(days: 15)),
      photos: [
        'https://picsum.photos/300/200?random=11',
        'https://picsum.photos/300/200?random=12',
      ],
      helpful: 12,
    ),
    Review(
      id: '2',
      userName: 'Mike Chen',
      userAvatar: 'https://picsum.photos/100/100?random=2',
      rating: 4.5,
      reviewText:
          'Great hotel with excellent amenities. The pool area was fantastic and the breakfast was delicious. Staff was very helpful.',
      dateOfStay: DateTime.now().subtract(const Duration(days: 30)),
      photos: [
        'https://picsum.photos/300/200?random=13',
      ],
      helpful: 8,
    ),
    Review(
      id: '3',
      userName: 'Emily Davis',
      userAvatar: 'https://picsum.photos/100/100?random=3',
      rating: 4.0,
      reviewText:
          'Good value for money. Rooms are comfortable and clean. Location is convenient for exploring the city.',
      dateOfStay: DateTime.now().subtract(const Duration(days: 45)),
      photos: [],
      helpful: 5,
    ),
    Review(
      id: '4',
      userName: 'Robert Wilson',
      userAvatar: 'https://picsum.photos/100/100?random=4',
      rating: 5.0,
      reviewText:
          'Outstanding experience! The spa services were incredible and the dining options were top-notch. Highly recommended!',
      dateOfStay: DateTime.now().subtract(const Duration(days: 60)),
      photos: [
        'https://picsum.photos/300/200?random=14',
        'https://picsum.photos/300/200?random=15',
        'https://picsum.photos/300/200?random=16',
      ],
      helpful: 15,
    ),
    Review(
      id: '5',
      userName: 'Lisa Martinez',
      userAvatar: 'https://picsum.photos/100/100?random=5',
      rating: 3.5,
      reviewText:
          'Decent hotel but the rooms could use some updating. Service was good and location is excellent.',
      dateOfStay: DateTime.now().subtract(const Duration(days: 75)),
      photos: [],
      helpful: 3,
    ),
    Review(
      id: '6',
      userName: 'David Brown',
      userAvatar: 'https://picsum.photos/100/100?random=6',
      rating: 4.8,
      reviewText:
          'Perfect for business trips. Fast WiFi, comfortable workspace, and great room service.',
      dateOfStay: DateTime.now().subtract(const Duration(days: 90)),
      photos: [
        'https://picsum.photos/300/200?random=17',
      ],
      helpful: 7,
    ),
    Review(
      id: '7',
      userName: 'Jennifer Lee',
      userAvatar: 'https://picsum.photos/100/100?random=7',
      rating: 2.5,
      reviewText:
          'The hotel was okay but had some maintenance issues. The staff was friendly but slow to respond to requests.',
      dateOfStay: DateTime.now().subtract(const Duration(days: 105)),
      photos: [],
      helpful: 2,
    ),
    Review(
      id: '8',
      userName: 'Thomas Anderson',
      userAvatar: 'https://picsum.photos/100/100?random=8',
      rating: 5.0,
      reviewText:
          'Exceptional in every way! From check-in to check-out, everything was perfect. The executive lounge is fantastic.',
      dateOfStay: DateTime.now().subtract(const Duration(days: 120)),
      photos: [
        'https://picsum.photos/300/200?random=18',
        'https://picsum.photos/300/200?random=19',
      ],
      helpful: 20,
    ),
  ];

  // Hotel rating summary
  final Map<String, dynamic> _hotelRating = {
    'overall': 4.4,
    'totalReviews': 1287,
    'distribution': {
      5: 650,
      4: 400,
      3: 150,
      2: 50,
      1: 37,
    },
  };

  // State variables
  SortOption _selectedSort = SortOption.newest;
  int _currentPage = 1;
  final int _reviewsPerPage = 5;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  List<Review> get _sortedReviews {
    List<Review> sorted = List.from(_reviews);

    switch (_selectedSort) {
      case SortOption.newest:
        sorted.sort((a, b) => b.dateOfStay.compareTo(a.dateOfStay));
        break;
      case SortOption.highestRated:
        sorted.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case SortOption.lowestRated:
        sorted.sort((a, b) => a.rating.compareTo(b.rating));
        break;
      case SortOption.mostHelpful:
        sorted.sort((a, b) => b.helpful.compareTo(a.helpful));
        break;
    }

    return sorted;
  }

  List<Review> get _paginatedReviews {
    final startIndex = (_currentPage - 1) * _reviewsPerPage;
    final endIndex = startIndex + _reviewsPerPage;
    return _sortedReviews.sublist(
      0,
      endIndex > _sortedReviews.length ? _sortedReviews.length : endIndex,
    );
  }

  bool get _hasMoreReviews {
    return _currentPage * _reviewsPerPage < _sortedReviews.length;
  }

  void _loadMoreReviews() {
    if (_isLoading || !_hasMoreReviews) return;

    setState(() {
      _isLoading = true;
    });

    // Simulate API call delay
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _currentPage++;
        _isLoading = false;
      });
    });
  }

  void _changeSortOption(SortOption option) {
    setState(() {
      _selectedSort = option;
      _currentPage = 1; // Reset to first page when sorting changes
    });
  }

  void _writeReview() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Write a Review'),
        content: const Text('This feature will open a review submission form.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Review submission form opened!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  void _markHelpful(String reviewId) {
    setState(() {
      final review = _reviews.firstWhere((r) => r.id == reviewId);
      review.helpful++;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Marked as helpful'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Guest Reviews',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Rating Summary
          _buildRatingSummary(),

          // Sort and Filter Options
          _buildSortOptions(),

          // Reviews List
          Expanded(
            child: _buildReviewsList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _writeReview,
        backgroundColor: const Color(0xFF2196F3),
        child: const Icon(Icons.edit, color: Colors.white),
      ),
    );
  }

  Widget _buildRatingSummary() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Overall Rating
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Overall Rating',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          _hotelRating['overall'].toString(),
                          style: GoogleFonts.poppins(
                            fontSize: 36,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.star, color: Colors.amber, size: 24),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_hotelRating['totalReviews']} reviews',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    _buildRatingBar(5, _hotelRating['distribution'][5]),
                    _buildRatingBar(4, _hotelRating['distribution'][4]),
                    _buildRatingBar(3, _hotelRating['distribution'][3]),
                    _buildRatingBar(2, _hotelRating['distribution'][2]),
                    _buildRatingBar(1, _hotelRating['distribution'][1]),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRatingBar(int stars, int count) {
    final total = _hotelRating['totalReviews'];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text(
            '$stars',
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.star, size: 14, color: Colors.amber),
          const SizedBox(width: 8),
          Expanded(
            child: LinearProgressIndicator(
              value: count / total,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(
                _getRatingColor(stars.toDouble()),
              ),
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '$count',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Color _getRatingColor(double rating) {
    if (rating >= 4) return Colors.green;
    if (rating >= 3) return Colors.orange;
    return Colors.red;
  }

  Widget _buildSortOptions() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            'Sort by:',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 8),
          ...SortOption.values.map((option) {
            final isSelected = _selectedSort == option;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(
                  _getSortOptionText(option),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: isSelected ? Colors.white : Colors.grey[700],
                  ),
                ),
                selected: isSelected,
                onSelected: (_) => _changeSortOption(option),
                backgroundColor: Colors.grey[100],
                selectedColor: const Color(0xFF2196F3),
                checkmarkColor: Colors.white,
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  String _getSortOptionText(SortOption option) {
    switch (option) {
      case SortOption.newest:
        return 'Newest';
      case SortOption.highestRated:
        return 'Highest Rated';
      case SortOption.lowestRated:
        return 'Lowest Rated';
      case SortOption.mostHelpful:
        return 'Most Helpful';
    }
  }

  Widget _buildReviewsList() {
    return NotificationListener<ScrollNotification>(
      onNotification: (scrollNotification) {
        if (scrollNotification is ScrollEndNotification &&
            scrollNotification.metrics.pixels ==
                scrollNotification.metrics.maxScrollExtent &&
            _hasMoreReviews &&
            !_isLoading) {
          _loadMoreReviews();
        }
        return false;
      },
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _paginatedReviews.length + (_hasMoreReviews ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == _paginatedReviews.length) {
            return _buildLoadingIndicator();
          }
          return _buildReviewCard(_paginatedReviews[index]);
        },
      ),
    );
  }

  Widget _buildReviewCard(Review review) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Info and Rating
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(review.userAvatar),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        review.userName,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Stayed ${DateFormat('MMM yyyy').format(review.dateOfStay)}',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                _buildStarRating(review.rating),
              ],
            ),
            const SizedBox(height: 12),

            // Review Text
            Text(
              review.reviewText,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[700],
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),

            // Review Photos
            if (review.photos.isNotEmpty) ...[
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: review.photos.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 120,
                      height: 100,
                      margin: EdgeInsets.only(
                        right: index == review.photos.length - 1 ? 0 : 8,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: NetworkImage(review.photos[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
            ],

            // Helpful Button
            Row(
              children: [
                TextButton.icon(
                  onPressed: () => _markHelpful(review.id),
                  icon: const Icon(Icons.thumb_up, size: 16),
                  label: Text(
                    'Helpful (${review.helpful})',
                    style: GoogleFonts.poppins(fontSize: 12),
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.grey[600],
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                ),
                const Spacer(),
                Text(
                  DateFormat('MMM dd, yyyy').format(review.dateOfStay),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStarRating(double rating) {
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < rating.floor()
              ? Icons.star
              : (index < rating ? Icons.star_half : Icons.star_border),
          color: Colors.amber,
          size: 16,
        );
      }),
    );
  }

  Widget _buildLoadingIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: _isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : TextButton(
                onPressed: _loadMoreReviews,
                child: Text(
                  'Load More Reviews',
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF2196F3),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
      ),
    );
  }
}

class Review {
  final String id;
  final String userName;
  final String userAvatar;
  final double rating;
  final String reviewText;
  final DateTime dateOfStay;
  final List<String> photos;
  int helpful;

  Review({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.rating,
    required this.reviewText,
    required this.dateOfStay,
    required this.photos,
    required this.helpful,
  });
}

enum SortOption {
  newest,
  highestRated,
  lowestRated,
  mostHelpful,
}
