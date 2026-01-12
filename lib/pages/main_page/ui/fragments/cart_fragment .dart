import 'package:ecomapp/core/constainsts/my_colors.dart';
import 'package:ecomapp/core/widgets/cart_product_item.dart';
import 'package:ecomapp/core/widgets/circle_button.dart';
import 'package:ecomapp/providers/cart_provider.dart';
import 'package:ecomapp/router/route_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class CartFragment extends StatelessWidget {
  const CartFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [const _Header(), const _ProductSection(), _BillingSection()],
    );
  }
}

class _BillingSection extends StatelessWidget {
  _BillingSection({
    super.key,
  });

  TextEditingController _cardNumberTextController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Shipping  Information",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: MyColors.primarycolor,
              ),
            ),
            TextField(
              controller: _cardNumberTextController,
              decoration: InputDecoration(
                hintText: "Card Number",
                fillColor: MyColors.inputBackground,
                filled: true,
                contentPadding:
                    EdgeInsets.symmetric(vertical: 26.0, horizontal: 18.0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(color: Colors.transparent, width: 0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(color: Colors.transparent, width: 0),
                ),
                focusedBorder: OutlineInputBorder(
                  gapPadding: 0.0,
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(color: Colors.transparent, width: 0),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Consumer<CartProvider>(
                builder: (context, cartprovider, child) => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total (${cartprovider.totalItemsCount} Item)",
                      style: TextStyle(color: MyColors.primarycolor),
                    ),
                    Text(
                      "\$${cartprovider.totalPrice}",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: MyColors.primarycolor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Shipping Fee",
                    style: TextStyle(color: MyColors.primarycolor),
                  ),
                  Text(
                    "\$10",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: MyColors.primarycolor,
                    ),
                  ),
                ],
              ),
            ),
            Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Sub Total",
                    style: TextStyle(color: MyColors.primarycolor),
                  ),
                  Text(
                    "\$130",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: MyColors.primarycolor,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 56.h,
              child: ElevatedButton(
                onPressed: () async {
                  bool isPaymentSuccessed =
                      Provider.of<CartProvider>(context, listen: false)
                          .payNow(_cardNumberTextController.text);

                  if (!isPaymentSuccessed) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Payment failed")));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Payment Successful")));
                    context.goNamed(RouteNames.MAIN_PAGE);
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Pay Now",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                style: ElevatedButton.styleFrom(
                    backgroundColor: MyColors.primarycolor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40.r),
                    )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductSection extends StatelessWidget {
  const _ProductSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Consumer<CartProvider>(
        builder: (context, cartProvider, child) =>
            cartProvider.items.length == 0
                ? Center(child: Text("No Products in Cart"))
                : ListView.builder(
                    itemCount: cartProvider.items.length,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) => CartProductItem(
                      productquantity: cartProvider.items[index],
                    ),
                  ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      sliver: SliverAppBar(
        backgroundColor: Colors.transparent,
        leading: InkWell(
          onTap: () => context.pop(),
          child: CircleButton(
            icon: CircleAvatar(
              radius: 24.0,
              backgroundColor: Colors.white,
              child: Image.asset(
                "assets/graphics/common/back_arrow.png",
                width: 14.0,
              ),
            ),
          ),
        ),
        actions: [
          Center(
            child: Text(
              "Checkout",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: MyColors.primarycolor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
