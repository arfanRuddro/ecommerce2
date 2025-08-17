import 'product_model.dart';
import 'comment_model.dart';

class LiveStream {
  final String id;
  final String title;
  final String category;
  final bool isLive;
  final String storeName;
  final String currentViewers;
  final Duration duration;
  final List<Comment> comments;
  final Product featuredProduct;
  final int viewerCount;
  final Duration remainingTime;
  final String sellerMessage;

  LiveStream({
    required this.id,
    required this.title,
    required this.category,
    this.isLive = true,
    required this.storeName,
    required this.currentViewers,
    required this.duration,
    required this.comments,
    required this.featuredProduct,
    required this.viewerCount,
    required this.remainingTime,
    required this.sellerMessage,
  });

  String get formattedDuration {
    return '${duration.inHours}:${(duration.inMinutes % 60).toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}';
  }

  String get formattedRemainingTime {
    return '${remainingTime.inMinutes} Min';
  }
}