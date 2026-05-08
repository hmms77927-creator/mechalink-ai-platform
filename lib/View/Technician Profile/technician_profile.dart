// import 'package:flutter/material.dart';
// import 'package:mechalink/Constant/colors.dart';
// import 'package:mechalink/Constant/images.dart';
// import 'package:mechalink/View/Widgets/App_Container/app_container.dart';
//
// class TechnicianProfile extends StatefulWidget {
//   const TechnicianProfile({super.key});
//
//   @override
//   State<TechnicianProfile> createState() => _TechnicianProfileState();
// }
//
// class _TechnicianProfileState extends State<TechnicianProfile> {
//   @override
//   Widget build(BuildContext context) {
//     return  DefaultTabController(
//       length: 2,
//       child: Scaffold(
//         backgroundColor: AppColors.screencolor,
//         appBar: AppBar(
//           actions: [IconButton(onPressed: (){}, icon: Icon(Icons.more_vert))],
//         ),
//         body: Column(
//           children: [
//             Stack(
//               children: [
//                 Container(
//                   child:
//                       CircleAvatar(
//                         radius: 70,
//                         backgroundImage: AssetImage(AppImages.profile),
//                   ),
//                 ),
//                 Positioned(
//                   top: 90,
//                     left: 100,
//                     child: IconButton(onPressed: (){}, icon: Icon(Icons.camera))),
//               ],
//             ),
//             HeaderContainer(text: 'Juan Dela Cruz'),
//             TabBar(tabs: [
//               Tab(text: 'About'),
//               Tab(text: 'Reviews'),
//             ]
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:mechalink/Constant/colors.dart';
import 'package:mechalink/Constant/images.dart';
import 'package:mechalink/View/Widgets/App_Container/app_container.dart';

class TechnicianProfile extends StatefulWidget {
  const TechnicianProfile({super.key});

  @override
  State<TechnicianProfile> createState() => _TechnicianProfileState();
}

class _TechnicianProfileState extends State<TechnicianProfile> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.screencolor,
        appBar: AppBar(
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_vert),
            ),
          ],
        ),

        body: Column(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 70,
                  backgroundImage: AssetImage(AppImages.profile),
                ),

                Positioned(
                  top: 90,
                  left: 100,
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.camera_alt),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
            HeaderContainer(
              text: 'Juan Dela Cruz',
            ),

             TabBar(
              tabs: [
                Tab(text: 'About'),
                Tab(text: 'Reviews'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Center(
                    child: Text("About Tab"),
                  ),
                  Center(
                    child: Text("Reviews Tab"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
