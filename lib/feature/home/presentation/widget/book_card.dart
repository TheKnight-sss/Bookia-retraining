import 'package:bookia/components/buttons/main_button.dart';
import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/routes/navigation.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/feature/home/data/models/best_seller_response/product.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class BookCard extends StatelessWidget {
  const new({super.key, required this.book});

  final Product book;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        pushTo(context, Routes.details, extra: book);
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Hero(
                  tag: book.id ?? "",
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(10),
                    child: CachedNetworkImage(
                      imageUrl: book.image ?? "",
                      errorWidget: (context, error, stackTrace) =>
                          Image.asset(AppImages.welcome),
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Gap(10),
              SizedBox(
                height: 45,
                child: Text(
                  book.name ?? "",
                  style: TextStyles.stylesize16(color: AppColor.darkColor),
                ),
              ),
              Gap(5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "\$ ${book.price}",
                    style: TextStyles.stylesize16(color: AppColor.darkColor),
                  ),
                  MainButton(
                    text: "Buy",
                    onPressed: () {},
                    width: 80,
                    height: 30,
                    bgColor: AppColor.darkColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
