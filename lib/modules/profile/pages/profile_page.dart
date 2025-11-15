import 'package:bim/modules/profile/widget/profile_actions.dart';
import 'package:bim/modules/profile/widget/profile_header.dart';
import 'package:bim/modules/profile/widget/profile_tabs.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../controllers/profile_provider.dart';
import '../data/profile_repository.dart';

// هذا المتغير يمثل ID المستخدم الذي نقوم بعرض ملفه الشخصي
// يمكنك تغييره أثناء الاستدعاء
class ProfilePage extends StatelessWidget {
  final String userId;

  const ProfilePage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
          ProfileProvider(repo: ProfileRepository(dio: Dio()))
            ..loadProfile(userId),
      child: const _ProfileBody(),
    );
  }
}

// جسم الصفحة الديناميكي
class _ProfileBody extends StatelessWidget {
  const _ProfileBody();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ProfilePageContent(
              isBusiness: provider.isBusiness,
              data: provider.profile,
              posts: provider.posts,
              albums: provider.albums,
              onFollow: () =>
                  provider.follow(provider.profile["id"].toString()),
              onTarget: () =>
                  provider.target(provider.profile["id"].toString()),
            ),
    );
  }
}

// صفحة المحتوى
class ProfilePageContent extends StatefulWidget {
  final bool isBusiness;
  final Map<String, dynamic> data;
  final List<dynamic> posts;
  final List<dynamic> albums;

  final Function onFollow;
  final Function onTarget;

  const ProfilePageContent({
    super.key,
    required this.isBusiness,
    required this.data,
    required this.posts,
    required this.albums,
    required this.onFollow,
    required this.onTarget,
  });

  @override
  State<ProfilePageContent> createState() => _ProfilePageContentState();
}

class _ProfilePageContentState extends State<ProfilePageContent>
    with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;

    return SingleChildScrollView(
      child: Column(
        children: [
          // الهيدر
          ProfileHeader(
            name: data["name"] ?? "",
            image: data["image"] ?? "",
            cover: data["cover"] ?? "",
            isBusiness: widget.isBusiness,
          ),

          SizedBox(height: 12),

          // Counters
          ProfileCounters(
            followers: data["followers"] ?? 0,
            targets: data["targets"] ?? 0,
            rate: data["rate"] ?? 0,
          ),

          SizedBox(height: 12),

          // Actions follow / target
          ProfileActions(
            isBusiness: widget.isBusiness,
            onFollow: widget.onFollow,
            onTarget: widget.onTarget,
          ),

          SizedBox(height: 12),

          // Tabs
          ProfileTabs(
            controller: _tab,
            posts: widget.posts,
            albums: widget.albums,
            info: data,
          ),
        ],
      ),
    );
  }
}

// import 'package:bim/modules/profile/widget/app_business_header.dart';
// import 'package:bim/modules/profile/widget/profile_actions.dart';
// import 'package:bim/modules/profile/widget/profile_counters.dart';
// import 'package:bim/modules/profile/widget/profile_tabs.dart';
// import 'package:flutter/material.dart';

// class ProfilePage extends StatelessWidget {
//   final bool isBusiness;
//   final Map<String, dynamic> data;

//   const ProfilePage({super.key, required this.isBusiness, required this.data});

//   @override
//   Widget build(BuildContext context) {
//     final scheme = Theme.of(context).colorScheme;

//     return Scaffold(
//       backgroundColor: scheme.surface,
//       body: NestedScrollView(
//         headerSliverBuilder: (_, __) => [
//           SliverToBoxAdapter(
//             child: Column(
//               children: [
//                 // HEADER
//                 AppBusinessHeader(
//                   coverUrl: data["cover"],
//                   logoUrl: data["logo"],
//                   businessName: data["name"],
//                 ),

//                 const SizedBox(height: 60),

//                 // COUNTERS (Business فقط)
//                 if (isBusiness)
//                   ProfileCounters(
//                     followers: data["followers"] ?? 0,
//                     targets: data["targets"] ?? 0,
//                     rate: data["rate"] ?? 0.0,
//                   ),

//                 // ACTION BUTTONS
//                 ProfileActions(
//                   phone: data["phone"],
//                   whatsapp: data["phone"],
//                   userId: data["id"].toString(),
//                   isBusiness: isBusiness,
//                 ),

//                 const Divider(),
//               ],
//             ),
//           ),
//         ],

//         // BODY TABS
//         body: ProfileTabs(
//           userId: data["id"].toString(),
//           isBusiness: isBusiness,
//         ),
//       ),
//     );
//   }
// }
