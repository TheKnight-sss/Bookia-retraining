import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/utils/colors.dart';
import 'package:bookia/feature/wishlist/presentation/cubit/wish_list_cubit.dart';
import 'package:bookia/feature/wishlist/presentation/cubit/wish_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

import '../widget/wish_list_card.dart';

class WishListScreen extends StatelessWidget {
  const WishListScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WishListCubit()..getWishList(),
      child: Scaffold(
        appBar: AppBar(title: Text("Wish List")),
        body: BlocBuilder<WishListCubit, WishListState>(
          builder: (context, state) {
            var cubit = context.read<WishListCubit>();
            if(state is! WishListLoaded){
              return const Center(child: CircularProgressIndicator());
            }
            
            return cubit.books.isEmpty ? _emptyUi() : ListView.builder(
              itemCount: cubit.books.length,
              itemBuilder: (context, index) {
                var book = cubit.books[index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: WishListCard(book: book, onDelete: () {
                    cubit.removeFromWishList(productId: book.id ?? 0);
                  },
                  onRefresh: () {
                    cubit.getWishList();
                  },
                  )
                );
              },
            );
            
          },
        ),
      ),
    );
  }

  Center _emptyUi() {
    return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    AppImages.bookmark,
                    height: 100,
                    colorFilter: ColorFilter.mode(
                      AppColor.primaryColor,
                      BlendMode.srcIn,
                    ),
                  ),
                  Gap(20),
                  Text("No items in wish list"),
                ],
              ),
            );
  }
}
