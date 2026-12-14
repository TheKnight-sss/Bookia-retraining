import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/routes/navigation.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/feature/wishlist/data/models/wish_list_response/datum.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class WishListCard extends StatelessWidget {
  const WishListCard({super.key, required this.book, required this.onDelete, required this.onRefresh});

  final WishListProduct book;
  final Function() onDelete;
  final Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: AppColor.redColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) {
        onDelete();
      },
      child: GestureDetector(
        onTap: () {
          pushTo(context,Routes.details,extra: book.mapToProduct()).then((value) {
            onRefresh();
          });
        },
        child: Container(
          height: 140,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColor.cardColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Hero(
                tag: book.id ?? 0,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CachedNetworkImage(
                    imageUrl: book.image ?? AppImages.welcome,
                    width: 100,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Gap(15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      book.name ?? "Book Name",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.stylesize18(),
                    ),
                    Gap(10),
                    Text(
                      "\$${book.price ?? "0.00"}",
                      style: TextStyles.stylesize16(),
                    ),
                    Gap(10),
                    Text(
                      book.description ?? "Book Description",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.stylesize14(color: AppColor.greyColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
