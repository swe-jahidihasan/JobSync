import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/constants/app_assets.dart';
import 'package:job_sync/core/routes/app_router.dart';
import 'package:job_sync/core/routes/route_path.dart';
import '../../../data/models/category_item_model.dart';
import '../../../data/models/home_header_model.dart';
import '../../../data/models/home_search_model.dart';
import '../../../data/models/job_details_model.dart';
import '../../../data/models/provider_bio_model.dart';
import '../../../data/models/provider_details_model.dart';
import '../../../data/models/provider_gallery_model.dart';
import '../../../data/models/provider_skills_model.dart';
import '../../../data/models/provider_stats_model.dart';
import '../../../data/models/review_model.dart';
import '../../../data/models/review_summary_model.dart';
import '../../../data/models/service_category_group_model.dart';
import '../../../data/models/service_model.dart';
import '../../../data/models/service_provider_model.dart';
import '../../../domain/usecases/home_usecase.dart';

class HomeController extends GetxController {
  final HomeUseCase useCase;

  HomeController(this.useCase);

  // ==================== Home Screen Models ====================

  /// Search bar text controller
  final TextEditingController searchController = TextEditingController();

  /// Home Header section model (greeting, user name, logo & notification icon)
  final Rx<HomeHeaderModel> headerSection = const HomeHeaderModel(
    greetingPrefix: 'Hello ',
    userName: 'Oliver Smith',
    subtitle: 'Welcome back!',
    logoAsset: AppAssets.onboarding0,
    brandAsset: AppAssets.trusted,
    notificationIconAsset: AppAssets.notification,
  ).obs;

  /// Home Search Bar section model (hint text & active query)
  final Rx<HomeSearchModel> searchSection = const HomeSearchModel(
    hintText: 'Search for services requested id ...',
  ).obs;

  /// Popular Services section model list
  final RxList<ServiceModel> services = const [
    ServiceModel(
      id: '1',
      title: 'Plumbing',
      icon: AppAssets.plumber,
    ),
    ServiceModel(
      id: '2',
      title: 'Electric',
      icon: AppAssets.multimeter,
    ),
    ServiceModel(
      id: '3',
      title: 'Solar',
      icon: AppAssets.solar,
    ),
  ].obs;

  /// Popular Service Providers section model list (reused in ServiceProviderScreen)
  final RxList<ServiceProviderModel> providers = const [
    ServiceProviderModel(
      id: '1',
      name: 'Jackson',
      profession: 'Electrician',
      rating: 4.8,
      price: '\$100',
      image: AppAssets.jakson,
    ),
    ServiceProviderModel(
      id: '2',
      name: 'Jackson',
      profession: 'Electrician',
      rating: 4.8,
      price: '\$100',
      image: AppAssets.jak,
    ),
    ServiceProviderModel(
      id: '3',
      name: 'Jackson',
      profession: 'Electrician',
      rating: 4.8,
      price: '\$100',
      image: AppAssets.fiki,
    ),
    ServiceProviderModel(
      id: '4',
      name: 'Jackson',
      profession: 'Electrician',
      rating: 4.8,
      price: '\$100',
      image: AppAssets.handyman1,
    ),
    ServiceProviderModel(
      id: '5',
      name: 'Jackson',
      profession: 'Electrician',
      rating: 4.8,
      price: '\$100',
      image: AppAssets.jakson,
    ),
    ServiceProviderModel(
      id: '6',
      name: 'Jackson',
      profession: 'Electrician',
      rating: 4.8,
      price: '\$100',
      image: AppAssets.jak,
    ),
    ServiceProviderModel(
      id: '7',
      name: 'Jackson',
      profession: 'Electrician',
      rating: 4.8,
      price: '\$100',
      image: AppAssets.fiki,
    ),
    ServiceProviderModel(
      id: '8',
      name: 'Jackson',
      profession: 'Electrician',
      rating: 4.8,
      price: '\$100',
      image: AppAssets.handyman1,
    ),
  ].obs;

  // ==================== Categories Screen Models ====================

  /// Service Category Groups & Items model list
  final RxList<ServiceCategoryGroupModel> categoryGroups = const [
    ServiceCategoryGroupModel(
      id: '1',
      title: 'Maintenance',
      items: [
        CategoryItemModel(
          id: '1_1',
          name: 'Air condition',
          iconData: Icons.ac_unit_rounded,
          iconColor: Color(0xFFFFA726),
        ),
        CategoryItemModel(
          id: '1_2',
          name: 'Electric Work',
          imageAsset: AppAssets.multimeter,
        ),
        CategoryItemModel(
          id: '1_3',
          name: 'Siding repair',
          iconData: Icons.table_restaurant_rounded,
          iconColor: Color(0xFFEF5350),
        ),
        CategoryItemModel(
          id: '1_4',
          name: 'Plumbing',
          imageAsset: AppAssets.plumber,
        ),
      ],
    ),
    ServiceCategoryGroupModel(
      id: '2',
      title: 'Cleaning',
      items: [
        CategoryItemModel(
          id: '2_1',
          name: 'Home flooring',
          iconData: Icons.cleaning_services_rounded,
          iconColor: Color(0xFF42A5F5),
        ),
        CategoryItemModel(
          id: '2_2',
          name: 'Gutter',
          iconData: Icons.roofing_rounded,
          iconColor: Color(0xFF78909C),
        ),
        CategoryItemModel(
          id: '2_3',
          name: 'Carpet',
          iconData: Icons.weekend_rounded,
          iconColor: Color(0xFF5C6BC0),
        ),
        CategoryItemModel(
          id: '2_4',
          name: 'Deep cleaning',
          imageAsset: AppAssets.roomCleaner,
        ),
      ],
    ),
    ServiceCategoryGroupModel(
      id: '3',
      title: 'Home improvement',
      items: [
        CategoryItemModel(
          id: '3_1',
          name: 'Drilling',
          iconData: Icons.construction_rounded,
          iconColor: Color(0xFFEC407A),
        ),
        CategoryItemModel(
          id: '3_2',
          name: 'lawn',
          iconData: Icons.grass_rounded,
          iconColor: Color(0xFF66BB6A),
        ),
        CategoryItemModel(
          id: '3_3',
          name: 'Weed control',
          iconData: Icons.eco_rounded,
          iconColor: Color(0xFF26A69A),
        ),
        CategoryItemModel(
          id: '3_4',
          name: 'Solar',
          imageAsset: AppAssets.solar,
        ),
      ],
    ),
    ServiceCategoryGroupModel(
      id: '4',
      title: 'Security',
      items: [
        CategoryItemModel(
          id: '4_1',
          name: 'Cameras',
          iconData: Icons.videocam_rounded,
          iconColor: Color(0xFF26C6DA),
        ),
        CategoryItemModel(
          id: '4_2',
          name: 'Burglar alarm',
          iconData: Icons.notifications_active_rounded,
          iconColor: Color(0xFFEF5350),
        ),
        CategoryItemModel(
          id: '4_3',
          name: 'Sturdy lock',
          iconData: Icons.lock_rounded,
          iconColor: Color(0xFF7E57C2),
        ),
        CategoryItemModel(
          id: '4_4',
          name: 'Key Access',
          iconData: Icons.vpn_key_rounded,
          iconColor: Color(0xFFFFA000),
        ),
      ],
    ),
    ServiceCategoryGroupModel(
      id: '5',
      title: 'Car Maintenance',
      items: [
        CategoryItemModel(
          id: '5_1',
          name: 'Car wash',
          iconData: Icons.local_car_wash_rounded,
          iconColor: Color(0xFF42A5F5),
        ),
        CategoryItemModel(
          id: '5_2',
          name: 'Oil change',
          iconData: Icons.car_repair_rounded,
          iconColor: Color(0xFFFFB300),
        ),
        CategoryItemModel(
          id: '5_3',
          name: 'Tire repair',
          iconData: Icons.tire_repair_rounded,
          iconColor: Color(0xFF78909C),
        ),
        CategoryItemModel(
          id: '5_4',
          name: 'Battery',
          iconData: Icons.battery_charging_full_rounded,
          iconColor: Color(0xFF4CAF50),
        ),
      ],
    ),
  ].obs;

  // ==================== Provider Details Screen Models ====================

  /// Provider Header & Hourly Rate section model
  final Rx<ProviderDetailsModel> providerDetails = const ProviderDetailsModel(
    id: '1',
    provider: ServiceProviderModel(
      id: '1',
      name: 'Jackson',
      profession: 'Electrician',
      rating: 4.9,
      price: '\$100',
      image: AppAssets.roy,
    ),
    hourlyRate: '\$20/hr',
  ).obs;

  /// Provider Stats Card section model (rating, orders, experience)
  final Rx<ProviderStatsModel> providerStats = const ProviderStatsModel(
    rating: 4.9,
    completedOrders: 58,
    experience: '4 Years',
  ).obs;

  /// Provider Skills section model
  final Rx<ProviderSkillsModel> providerSkills = const ProviderSkillsModel(
    skills: ['Lighting', 'Circuit', 'Wiring', 'Repairs'],
  ).obs;

  /// Provider Bio section model
  final Rx<ProviderBioModel> providerBio = const ProviderBioModel(
    bio:
        "I'm Jackson, a licensed electrician with a passion for safe, efficient, and code-compliant electrical work. With over 08 years of hands-on experience, I'm committed to powering your home with precision and care.",
  ).obs;

  /// Provider Gallery section model
  final Rx<ProviderGalleryModel> providerGallery = const ProviderGalleryModel(
    images: [
      AppAssets.electrician,
      AppAssets.drawingCleaner,
      AppAssets.roomCleaner,
      AppAssets.electrician,
    ],
  ).obs;

  /// Provider Reviews section model list
  final RxList<ReviewModel> providerReviews = const [
    ReviewModel(
      id: '1',
      reviewerName: 'Josh Peter',
      reviewerAvatar: AppAssets.dp,
      date: '13/12/2024',
      rating: 5.0,
      comment:
          'Jackson Electrician was fantastic! Fast response, professional work, and everything was done safely and efficiently. Highly recommend.',
    ),
    ReviewModel(
      id: '2',
      reviewerName: 'Caleb',
      reviewerAvatar: AppAssets.dp,
      date: '13/12/2024',
      rating: 5.0,
      comment:
          "Reliable and knowledgeable. Solved a tricky wiring issue others couldn't. Great communication too!",
    ),
    ReviewModel(
      id: '3',
      reviewerName: 'Eileen',
      reviewerAvatar: AppAssets.dp,
      date: '11/12/2024',
      rating: 5.0,
      comment:
          'Top-notch service. On time, honest pricing, and very clean work. Will definitely call again for future electrical needs.',
    ),
  ].obs;

  // ==================== Job Details & Review Summary Models ====================

  /// Selected thumbnail index for Job Details image gallery
  final RxInt selectedJobImageIndex = 0.obs;

  /// Job Details section model (title, images, description, booking info, price)
  final Rx<JobDetailsModel> jobDetails = const JobDetailsModel(
    id: '1',
    title: 'Tv repair and installation',
    images: [
      AppAssets.review,
      AppAssets.review,
    ],
    description:
        'Need TV repair and wall-mount installation. TV and bracket already available.',
    service: 'Electrician',
    specializations: 'Home Installation, Repair',
    address: 'Capitol Hill, Seattle, WA 98102',
    bookingDate: 'December 23, 2023',
    bookingHours: '10:00 AM',
    totalPrice: '\$240',
  ).obs;

  /// "Service by" Provider section model (reused in Review Summary)
  final Rx<ServiceProviderModel> jobProvider = const ServiceProviderModel(
    id: '1',
    name: 'Jackson',
    profession: 'Electrician',
    rating: 4.8,
    price: '\$320',
    image: AppAssets.jakson1,
    reviewCount: 8,
  ).obs;

  /// Review Summary screen model (`Book Jackson` / `Review Summary`)
  final Rx<ReviewSummaryModel> reviewSummary = const ReviewSummaryModel(
    screenTitle: 'Book Jackson',
    sectionTitle: 'Review Summary',
    provider: ServiceProviderModel(
      id: '1',
      name: 'Jackson',
      profession: 'Electrician',
      rating: 4.8,
      price: '\$320',
      image: AppAssets.jakson1,
      reviewCount: 8,
    ),
    hourlyRate: '\$20/hr',
    jobDetails: JobDetailsModel(
      id: '1',
      title: 'Tv repair and installation',
      images: [
        AppAssets.review,
        AppAssets.review,
      ],
      description:
          'Need TV repair and wall-mount installation. TV and bracket already available.',
      service: 'Electrician',
      specializations: 'Home Installation, Repair',
      address:
          'Street no. 23 Ouch west road\nAlibagh, Alibagh, Ouch, 18750,\nPakistan',
      bookingDate: 'December 23, 2023',
      bookingHours: '10:00 AM',
      totalPrice: '\$240',
    ),
  ).obs;

  // ==================== Home Screen Actions ====================

  void onNotificationTap() {
    AppRouter.pushNamed(RoutePath.notificationScreen);
  }

  void onSearchChanged(String query) {
    searchSection.value = searchSection.value.copyWith(query: query);
  }

  // ==================== Categories & Service Provider Actions ====================

  void onViewAllServices() {
    AppRouter.pushNamed(RoutePath.categoriesScreen);
  }

  void onCategoriesBackTap() {
    AppRouter.pop();
  }

  void onCategoryItemTap(
    ServiceCategoryGroupModel group,
    CategoryItemModel item,
  ) {
    // Handle category item tap or navigate to service detail/providers
  }

  void onServiceTap(ServiceModel service) {
    // Handle service selection
  }

  void onViewAllProviders() {
    AppRouter.pushNamed(RoutePath.serviceProviderScreen);
  }

  void onServiceProviderBackTap() {
    AppRouter.pop();
  }

  // ==================== Provider Details Actions ====================

  void onProviderDetails(ServiceProviderModel provider) {
    // Handle view provider details
    AppRouter.pushNamed(RoutePath.providerDetailsScreen);
  }

  void onProviderDetailsBackTap() {
    AppRouter.pop();
  }

  void onChatWithProvider() {
    // Handle chat with provider
  }

  void onDeclineProvider() {
    AppRouter.pop();
  }

  void onAcceptProvider() {
    AppRouter.pushNamed(RoutePath.reviewSummaryScreen);
  }

  // ==================== Job Details & Review Summary Actions ====================

  void onJobDetailsBackTap() {
    AppRouter.pop();
  }

  void onSelectJobImage(int index) {
    selectedJobImageIndex.value = index;
  }

  void onReviewTap() {
    AppRouter.pushNamed(RoutePath.reviewSummaryScreen);
  }

  void onReviewSummaryBackTap() {
    AppRouter.pop();
  }

  void onBookReviewSummary() {
    AppRouter.pop();
  }

  void onCompleteJob() {
    AppRouter.pop();
  }

  void onViewAllGallery() {
    // Handle view all gallery
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
