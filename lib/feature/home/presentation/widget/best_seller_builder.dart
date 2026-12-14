import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/feature/home/data/models/best_seller_response/product.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

import 'book_card.dart';

class BestSellerBuilder extends StatelessWidget {
  const new({super.key, required this.books});

  final List<Product> books;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Best Seller", style: TextStyles.stylesize24()),
        Gap(15),
        GridView.builder(
          physics: NeverScrollableScrollPhysics(),
          itemCount: books.length,
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            crossAxisCount: 2,
            mainAxisExtent: 285,
          ),
          itemBuilder: (context, index) {
            var book = books[index];
            return BookCard(book: book);
          },
        ),
      ],
    );
  }
}
