import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/services/local/local_helper.dart';
import 'package:bookia/core/utils/colors.dart';
import 'package:bookia/feature/home/presentation/page/home_screen.dart';
import 'package:bookia/feature/wishlist/presentation/page/wish_list_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class MainAppScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainAppScreen> {
  int _currentIndex = 0;

  List<Widget> screens = [HomeScreen(), WishListScreen()];

  var data = SharedPref.getUserData();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
        items: [
          _buildNavBarItem(label: "Home", iconPath: AppImages.home),
          _buildNavBarItem(label: "wishlist", iconPath: AppImages.bookmark),
          _buildNavBarItem(label: "cart", iconPath: AppImages.cartsvg),
          _buildNavBarItem(label: "home", iconPath: AppImages.profile),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildNavBarItem({
    required String label,
    required String iconPath,
  }) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(iconPath),
      label: label,
      activeIcon: SvgPicture.asset(
        iconPath,
        colorFilter: ColorFilter.mode(AppColor.primaryColor, BlendMode.srcIn),
      ),
    );
  }
}
