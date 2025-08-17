import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_project/views/search_screen.dart';
import '../../controllers/home_controller.dart';
import '../widgets/category_section.dart';
import '../widgets/live_stream_card.dart';
import 'cart_page.dart';
import 'live_stream_page.dart';
import 'order_activity_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController controller = Get.put(HomeController());

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ShopMyStream'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Get.to(() =>  SearchPage()),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Get.to(() => CartPage()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Category tabs
            SizedBox(
              height: 50,
              child: Obx(
                    () => ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.categories.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: ChoiceChip(
                        label: Text(controller.categories[index]),
                        selected:
                        controller.selectedCategoryIndex.value == index,
                        onSelected: (selected) {
                          controller.selectedCategoryIndex.value = index;
                        },
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Live Streams Section
            Obx(
                  () => CategorySection(
                title: "Live Streams",
                children: controller.liveStreams
                    .map((stream) => SizedBox(
                  width: 200,
                  child: LiveStreamCard(stream: stream),
                ))
                    .toList(),
              ),
            ),
            // Trending Section
            Obx(
                  () => CategorySection(
                title: "Trending",
                children: controller.liveStreams
                    .map((stream) => SizedBox(
                  width: 200,
                  child: LiveStreamCard(stream: stream),
                ))
                    .toList(),
              ),
            ),
            // Fashion Section
            Obx(
                  () => CategorySection(
                title: "Fashion",
                children: controller.liveStreams
                    .map((stream) => SizedBox(
                  width: 200,
                  child: LiveStreamCard(stream: stream),
                ))
                    .toList(),
              ),
            ),
            // Multiple "Watch now" sections
            for (int i = 0; i < 3; i++)
              Obx(
                    () => CategorySection(
                  title: "Watch now",
                  children: controller.liveStreams
                      .map((stream) => SizedBox(
                    width: 200,
                    child: LiveStreamCard(stream: stream),
                  ))
                      .toList(),
                ),
              ),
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
        currentIndex: 0, // My Orders is selected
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
              Get.to(()=>OrderActivityScreen());
              break;
            case 3:
              Get.toNamed("");
              break;
          }
        },
      ),
    );
  }
}
