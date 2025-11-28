// home_screen.dart (with full search integration)
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import '../Chat_Boot/Chat_Ai_Screen.dart';
import '../Util/app_const.dart';
import '../Util/category_card.dart';
import '../Util/doctor_card.dart';
import '../service/auth_service.dart';
import 'doctor_screen.dart';
import 'doctors_by_category.dart';
import 'appointment_screen.dart';
import 'disease_info_screen.dart';
import 'hospital_screen.dart';
import 'health_blog_screen.dart';
import 'get_started_screen.dart';
import 'peer_to_peer_donation_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomeMainContent(),
    const PeerToPeerDonationScreen(),
    const ProfileScreen(),
  ];

  void _onBottomNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Health Connect',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(189, 0, 0, 0),
            letterSpacing: 1.2,
            shadows: [
              Shadow(
                offset: Offset(2, 2),
                blurRadius: 4,
                color: Colors.black26,
              ),
              Shadow(
                offset: Offset(-1, -1),
                blurRadius: 2,
                color: Colors.white70,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: _onBottomNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.volunteer_activism), label: "Donate"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
      body: SafeArea(child: _pages[_selectedIndex]),
    );
  }
}

class HomeMainContent extends StatefulWidget {
  @override
  State<HomeMainContent> createState() => _HomeMainContentState();
}

class _HomeMainContentState extends State<HomeMainContent> {
  final PageController _pageController = PageController();
  late Timer _timer;
  final TextEditingController _searchController = TextEditingController();

  final List<String> appInfoSlides = [
    'Track your health records',
    'Get instant doctor consultation',
    'Manage prescriptions easily',
  ];

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
    _searchController.addListener(() {});
  }

  void _startAutoSlide() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_pageController.hasClients) {
        int nextPage = (_pageController.page?.round() ?? 0) + 1;
        if (nextPage >= appInfoSlides.length) nextPage = 0;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _onSearch(String query) {
    final q = query.toLowerCase();
    if (q.contains('doctor')) {
      Get.to(() => const DoctorsScreen());
    } else if (q.contains('hospital')) {
      Get.to(() => const HospitalScreen());
    } else if (q.contains('disease')) {
      Get.to(() => const DiseaseInfoScreen());
    } else if (q.contains('blog')) {
      Get.to(() => const HealthBlogScreen());
    } else if (q.contains('appointment')) {
      Get.to(() => const AppointmentScreen());
    } else {
      Get.snackbar('No results', 'Try another keyword',
          snackPosition: SnackPosition.BOTTOM);
    }
    _searchController.clear();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting & Avatar
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Hello,', style: TextStyle(fontSize: 18)),
                      FutureBuilder(
                        future: AuthService.getSessionUser(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const CircularProgressIndicator();
                          } else if (snapshot.hasData) {
                            final user = snapshot.data!;
                            return Text(user.username,
                                style: const TextStyle(
                                    fontSize: 24, fontWeight: FontWeight.bold));
                          } else {
                            return const Text('No user',
                                style: TextStyle(
                                    fontSize: 24, fontWeight: FontWeight.bold));
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Slider Card with Get Started
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.lightBlue[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      height: 100,
                      width: 100,
                      child: Lottie.asset('assets/animation.json'),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: SizedBox(
                        height: 100,
                        child: PageView.builder(
                          scrollDirection: Axis.vertical,
                          controller: _pageController,
                          itemCount: appInfoSlides.length,
                          itemBuilder: (context, index) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  appInfoSlides[index],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                GestureDetector(
                                  onTap: () =>
                                      Get.to(() => const GetStartedScreen()),
                                  child: Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.white70,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Center(
                                      child: Text('Get started',
                                          style:
                                              TextStyle(color: Colors.black)),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Search Bar (now functional)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _searchController,
                  textInputAction: TextInputAction.search,
                  onSubmitted: _onSearch,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                    hintText: 'How can we help you?',
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Categories
            SizedBox(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  CategoryCard(
                    categoryName: 'Dentist',
                    iconImagePath: 'lib/Icons/tooth.png',
                    onTap: () => Get.to(
                        () => DoctorListByCategoryScreen(category: 'Dentist')),
                  ),
                  CategoryCard(
                    categoryName: 'Surgeon',
                    iconImagePath: 'lib/Icons/surgeon.png',
                    onTap: () => Get.to(
                        () => DoctorListByCategoryScreen(category: 'Surgeon')),
                  ),
                  CategoryCard(
                    categoryName: 'Pharmacist',
                    iconImagePath: 'lib/Icons/medicine.png',
                    onTap: () => Get.to(() =>
                        DoctorListByCategoryScreen(category: 'Pharmacist')),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Doctor list heading
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    ' Top Doctors',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              height: 260,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  DoctorCard(
                    doctorImagePath: 'lib/Images/Doc4.png',
                    rating: '4.9',
                    doctorName: 'Dr. Bilal Hussain',
                    doctorProfession: 'General Physician',
                    onTap: () => Get.to(() => DoctorDetailScreen(
                          name: 'Dr. Bilal Hussain',
                          specialty: 'General Physician',
                          rating: '4.9',
                          imagePath: 'lib/Images/Doc4.png',
                        )),
                  ),
                  DoctorCard(
                    doctorImagePath:
                        'lib/Images/vecteezy_a-female-doctor-holding-a-tablet-computer_57225302.PNG',
                    rating: '4.4',
                    doctorName: 'Dr. Sara Malik',
                    doctorProfession: 'Psychologist',
                    onTap: () => Get.to(() => DoctorDetailScreen(
                          name: 'Dr. Sara Malik',
                          specialty: 'Psychologist',
                          rating: '4.4',
                          imagePath:
                              'lib/Images/vecteezy_a-female-doctor-holding-a-tablet-computer_57225302.PNG',
                        )),
                  ),
                  DoctorCard(
                    doctorImagePath:
                        'lib/Images/vecteezy_ai-generated-a-female-doctor-with-a-stethoscope-isolated-on_41409060.png',
                    rating: '5.0',
                    doctorName: 'Dr. Ayesha Khan',
                    doctorProfession: 'Surgeon',
                    onTap: () => Get.to(() => DoctorDetailScreen(
                          name: 'Dr. Ayesha Khan',
                          specialty: 'Surgeon',
                          rating: '5.0',
                          imagePath:
                              'lib/Images/vecteezy_ai-generated-a-female-doctor-with-a-stethoscope-isolated-on_41409060.png',
                        )),
                  ),
                  DoctorCard(
                    doctorImagePath:
                        'lib/Images/bruno-rodrigues-279xIHymPYY-unsplash.jpg',
                    rating: '4.0',
                    doctorName: 'Dr. Muzamil khan',
                    doctorProfession: 'Ortheopedic',
                    onTap: () => Get.to(() => DoctorDetailScreen(
                          name: 'Dr. Muzamil khan',
                          specialty: 'Ortheopedic',
                          rating: '4.0',
                          imagePath:
                              'lib/Images/bruno-rodrigues-279xIHymPYY-unsplash.jpg',
                        )),
                  ),
                  DoctorCard(
                    doctorImagePath: 'lib/Images/Doc1.jpg',
                    rating: '5.0',
                    doctorName: ' Dr. Raza Siddiqui',
                    doctorProfession: 'Neurology',
                    onTap: () => Get.to(() => DoctorDetailScreen(
                          name: 'Dr. Raza Siddiqui',
                          specialty: 'Neurology',
                          rating: '5.0',
                          imagePath: 'lib/Images/Doc1.jpg',
                        )),
                  ),
                  DoctorCard(
                    doctorImagePath:
                        'lib/Images/tmvmnt-media-rm7rZYdl3rY-unsplash.jpg',
                    rating: '4.2',
                    doctorName: 'Dr. Mahnoor Fatima',
                    doctorProfession: 'Dentist',
                    onTap: () => Get.to(() => DoctorDetailScreen(
                          name: 'Dr. Mahnoor Fatima',
                          specialty: 'Dentist',
                          rating: '4.2',
                          imagePath:
                              'lib/Images/tmvmnt-media-rm7rZYdl3rY-unsplash.jpg',
                        )),
                  ),
                  DoctorCard(
                    doctorImagePath:
                        'lib/Images/vecteezy_doctor-posing-portrait-photo_27298490.jpg',
                    rating: '4.2',
                    doctorName: 'Pharm-D Imran Ali',
                    doctorProfession: 'Pharmacist',
                    onTap: () => Get.to(() => DoctorDetailScreen(
                          name: 'harm-D Imran Ali',
                          specialty: 'Pharmaicst',
                          rating: '4.1',
                          imagePath:
                              'lib/Images/vecteezy_doctor-posing-portrait-photo_27298490.jpg',
                        )),
                  ),
                  DoctorCard(
                    doctorImagePath:
                        'lib/Images/bermix-studio-ODM_VsTM2QQ-unsplash.jpg',
                    rating: '4.6',
                    doctorName: 'Dr. Hina Qureshi',
                    doctorProfession: 'Dentist',
                    onTap: () => Get.to(() => DoctorDetailScreen(
                          name: 'Dr. Hina Qureshi',
                          specialty: 'Dentist',
                          rating: '4.6',
                          imagePath:
                              'lib/Images/bermix-studio-ODM_VsTM2QQ-unsplash.jpg',
                        )),
                  ),
                ],
              ),
            ),

            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
              child: const Text(
                'Quick Access',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 3 / 2,
                children: [
                  GestureDetector(
                    onTap: () => Get.to(() => const AppointmentScreen()),
                    child: const _FeatureCard(
                        icon: Icons.calendar_today, label: 'Appointments'),
                  ),
                  GestureDetector(
                    onTap: () => Get.to(() => const DiseaseInfoScreen()),
                    child: const _FeatureCard(
                        icon: Icons.info, label: 'Disease Info'),
                  ),
                  GestureDetector(
                    onTap: () => Get.to(() => const HospitalScreen()),
                    child: const _FeatureCard(
                        icon: Icons.local_hospital, label: 'Hospitals'),
                  ),
                  GestureDetector(
                    onTap: () => Get.to(() => const HealthBlogScreen()),
                    child: const _FeatureCard(
                        icon: Icons.article, label: 'Health Blogs'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 60),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            elevation: 20,
            onPressed: () {
              Get.to(() => const ChatAiScreen());
            },
            backgroundColor: Theme.of(context).primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
            child: const CircleAvatar(
              backgroundImage: AssetImage(ImageRes.AiChatBoot),
              radius: 30,
            ),
          ),
          const Text(
            'Chat.Ai',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeatureCard({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 36, color: Colors.blue),
          const SizedBox(height: 10),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
