import 'package:ecomapp/core/constainsts/asset_locations.dart';
import 'package:ecomapp/core/constainsts/my_colors.dart';
import 'package:ecomapp/pages/main_page/provider/main_page_provider.dart';
import 'package:ecomapp/pages/main_page/ui/fragments/cart_fragment%20.dart';
import 'package:ecomapp/pages/main_page/ui/fragments/home_fragment.dart';
import 'package:ecomapp/pages/main_page/ui/fragments/wish_list_fragment%20.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Mainpageprovider(),
      builder: (context, child) => Scaffold(
        body: Consumer<Mainpageprovider>(
          builder: (context, mainpageprovider, child) {
            if (mainpageprovider.getselectedtab() == 0) {
              return HomeFragment();
            }
            if (mainpageprovider.getselectedtab() == 1) {
              return CartFragment();
            }
            if (mainpageprovider.getselectedtab() == 2) {
              return WishListFragment();
            }
            return Center(child: Text("No Fragment Selected "));
          },
        ),
        bottomNavigationBar: Consumer<Mainpageprovider>(
          builder: (context, mainpageprovider, child) => Padding(
            padding: const EdgeInsets.all(12.0),
            child: Theme(
              data: Theme.of(context)
                  .copyWith(canvasColor: MyColors.primarycolor),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(40.0),
                child: BottomNavigationBar(
                  showSelectedLabels: false,
                  showUnselectedLabels: false,
                  currentIndex: mainpageprovider.getselectedtab(),
                  onTap: (index) => mainpageprovider.settab(index),
                  items: [
                    BottomNavigationBarItem(
                        icon: SizedBox(
                            width: 44.0,
                            height: 44.0,
                            child: Image.asset(AssetLocations.HOME_ICON)),
                        label: "Home"),
                    BottomNavigationBarItem(
                        icon: SizedBox(
                            width: 44.0,
                            height: 44.0,
                            child: Image.asset(AssetLocations.CART_ICON)),
                        label: "Cart"),
                    BottomNavigationBarItem(
                        icon: SizedBox(
                            width: 44.0,
                            height: 44.0,
                            child: Image.asset(AssetLocations.WISHLIST_ICON)),
                        label: "Wish List"),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
