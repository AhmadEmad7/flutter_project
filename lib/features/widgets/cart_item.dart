part of 'package:new_project/features/home_nav/screens/cart_screen.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({super.key, required this.amount});
  final String amount;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 345.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.greyColor),
      ),
      child: Row(
        children: [
          Expanded(child: Image.asset(AppAssets.tShirt)),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Very Fit T-Shirt",
                      style: AppTextStyles.kTextStyle14MediumWhite.copyWith(
                        color: Colors.black,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Icon(Icons.delete, color: Colors.red),
                    ),
                  ],
                ),
                Text(
                  "Size L",
                  style: AppTextStyles.kTextStyle16Grey.copyWith(
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      r"$ 1190",
                      style: AppTextStyles.kTextStyle16MediumBlack,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        spacing: 8.w,
                        children: [
                          Container(
                            height: 20.h,
                            width: 20.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2.r),
                              border: Border.all(color: AppColors.greyColor),
                            ),
                            child: Icon(Icons.remove_outlined, size: 15.w),
                          ),
                          Text(
                            amount,
                            style: AppTextStyles.kTextStyle16MediumBlack
                                .copyWith(fontWeight: FontWeight.w400),
                          ),
                          Container(
                            height: 20.h,
                            width: 20.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2.r),
                              border: Border.all(color: AppColors.greyColor),
                            ),
                            child: Icon(Icons.add, size: 15.w),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
