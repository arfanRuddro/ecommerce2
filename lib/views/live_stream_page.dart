import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/live_stream_controller.dart';
import '../widgets/comment_widget.dart';
import '../widgets/product_card.dart';
import '../widgets/size_selector.dart';
import 'home_screen.dart';



class LiveStreamPage extends StatefulWidget {


  LiveStreamPage({super.key});

  @override
  State<LiveStreamPage> createState() => _LiveStreamPageState();
}

class _LiveStreamPageState extends State<LiveStreamPage> {
  int selectedIndex = 0;

  final LiveStreamController controller = Get.put(LiveStreamController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Stream header with timer and viewers
            _buildStreamHeader(),

            // Stream content area
            Expanded(
              child: Stack(
                children: [
                  // Placeholder for video stream
                  Container(

                      color: Colors.grey[800]),

                  // Product overlay
                  Positioned(

                    top: 1,
                    left: 120,
                    right: 0,
                    child: ProductCard(product: controller.currentStream.value.featuredProduct),
                  ),

                  // Comments section
                  Positioned(
                    bottom: 0,
                    left: 0,
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.5,
                      height: MediaQuery.of(context).size.height * 0.2,
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: _buildCommentsSection(),
                    ),
                  ),
                ],
              ),
            ),

            // Bottom controls
            _buildBottomControls(),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.live_tv),
            label: 'Live Stream',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'My Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: 1, // My Orders is selected
        onTap: (index) {
          // Handle navigation
          switch (index) {
            case 0:
              Get.offAll(()=>HomePage());
              break;
            case 1:
              Get.to(()=>LiveStreamPage());
              break;
            case 2:

              break;
            case 3:
              Get.toNamed("");
              break;
          }
        },
      ),
    );
  }

  Widget _buildStreamHeader() {
    return Obx(() {
      final stream = controller.currentStream.value;
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stream.storeName,
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '© ${stream.currentViewers}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            Text(
              '${stream.duration.inHours}:${(stream.duration.inMinutes % 60).toString().padLeft(2, '0')}:${(stream.duration.inSeconds % 60).toString().padLeft(2, '0')}',
              style: const TextStyle(
                color: Colors.yellowAccent,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildCommentsSection() {
    return Obx(() {
      final comments = controller.currentStream.value.comments;
      return ListView.builder(
        reverse: true,
        itemCount: comments.length,
        itemBuilder: (context, index) {
          return CommentWidget(comment: comments[index]);
        },
      );
    });
  }

  Widget _buildBottomControls() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey,
      child: Column(
        children: [

          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (value) => controller.newComment.value = value,
                  decoration: InputDecoration(
                    hintText: 'Type your comment...',
                    hintStyle: const TextStyle(color: Colors.white54),
                    filled: true,
                    fillColor: Colors.grey[800],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(width: 8),
              Obx(() => IconButton(
                icon: const Icon(Icons.send, color: Colors.white),
                onPressed: controller.newComment.value.isEmpty
                    ? null
                    : () => controller.addComment(controller.newComment.value),
              )),
            ],
          ),
        ],
      ),
    );
  }
}