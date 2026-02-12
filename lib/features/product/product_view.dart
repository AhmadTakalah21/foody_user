import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

import '../../global/di/di.dart';
import '../../global/dio/dio_client.dart';
import 'cubit/states/product_cubit.dart';

class ProductView extends StatelessWidget {
  final int? categoryId;
  final int? restaurantId;
  final int? supCategoryId;
  final String? title;

  const ProductView({
    super.key,
    this.categoryId,
    this.restaurantId,
    this.supCategoryId,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => get<ProductCubit>()..fetchProducts(
        categoryId: categoryId,
        restaurantId: restaurantId,
        supCategoryId: supCategoryId,
        isRefresh: true,
      ),
      child: ProductScreen(
        categoryId: categoryId,
        restaurantId: restaurantId,
        supCategoryId: supCategoryId,
        title: title,
      ),
    );
  }
}

class ProductScreen extends StatefulWidget {
  final int? categoryId;
  final int? restaurantId;
  final int? supCategoryId;
  final String? title;

  const ProductScreen({
    super.key,
    this.categoryId,
    this.restaurantId,
    this.supCategoryId,
    this.title,
  });

  @override
  State<ProductScreen> createState() => _Productfeaturestate();
}

class _Productfeaturestate extends State<ProductScreen> {
  final ScrollController _scrollController = ScrollController();

  late final ProductCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = context.read<ProductCubit>();
    cubit.fetchProducts(
      categoryId: widget.categoryId,
      restaurantId: widget.restaurantId,
      supCategoryId: widget.supCategoryId,
      isRefresh: true,
    );

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      if (!cubit.hasReachedEnd && cubit.state is ProductSuccess) {
        cubit.fetchProducts(
          categoryId: widget.categoryId,
          restaurantId: widget.restaurantId,
          supCategoryId: widget.supCategoryId,
        );
      }
    }
  }


  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 0.0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.west, color: blackColor),
        ),
        title: Text(widget.title ?? "Items", style: bold18Black),
      ),
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading && cubit.state is! ProductSuccess) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductFail) {
            return Center(child: Text(state.error));
          } else if (state is ProductEmpty) {
            return Center(child: Text(state.message));
          } else if (state is ProductSuccess) {
            final itemList = state.products;
            return Column(
              children: [
                Expanded(
                  child: ListView(
                    controller: _scrollController,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(
                      fixPadding * 2.0,
                      fixPadding / 2,
                      fixPadding * 2.0,
                      fixPadding * 2.0,
                    ),
                    children: [
                      Wrap(
                        runSpacing: fixPadding * 1.5,
                        spacing: fixPadding * 1.5,
                        children: List.generate(
                          itemList.length,
                              (index) {
                            final item = itemList[index];

                            if (item.isSup == 1) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ProductView(
                                        supCategoryId: item.id,
                                        title: item.name,
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  width: (size.width - 55) / 2,
                                  padding: const EdgeInsets.all(fixPadding),
                                  decoration: BoxDecoration(
                                    color: whiteColor,
                                    borderRadius: BorderRadius.circular(10.0),
                                    boxShadow: boxShadow,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(item.name ?? '', style: bold16Black, textAlign: TextAlign.center),
                                ),
                              );
                            }

                            return GestureDetector(
                              onTap: () => Navigator.pushNamed(
                                context,
                                '/foodDetail',
                                arguments: item,
                              ),
                              child: Container(
                                width: (size.width - 55) / 2,
                                padding: const EdgeInsets.all(fixPadding),
                                decoration: BoxDecoration(
                                  color: whiteColor,
                                  borderRadius: BorderRadius.circular(10.0),
                                  boxShadow: boxShadow,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(fixPadding * 0.5),
                                      height: 78.0,
                                      width: double.maxFinite,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10.0),
                                        image: DecorationImage(
                                          image: (item.image != null && item.image != 'null')
                                              ? NetworkImage('$storagePath${item.image}')
                                              : const AssetImage('assets/images/placeholder.png') as ImageProvider,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    heightSpace,
                                    Text(item.name ?? '', style: semibold14Black, overflow: TextOverflow.ellipsis),
                                    heightBox(fixPadding * 0.3),
                                    Text(item.description ?? '', style: medium12Grey, overflow: TextOverflow.ellipsis),
                                    heightBox(fixPadding * 0.3),
                                    Row(
                                      children: [
                                        const Icon(Icons.grade_rounded, color: yellowColor, size: 15.0),
                                        widthBox(fixPadding * 0.3),
                                        Expanded(
                                          child: Text(
                                            item.rate != null ? item.rate!.toStringAsFixed(1) : '0.0',
                                            style: medium12Black,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        width5Space,
                                        Text(
                                          item.price != null ? '\$${item.price!.toStringAsFixed(2)}' : '\$0.00',
                                          style: semibold14Black,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                if (!cubit.hasReachedEnd)
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: CircularProgressIndicator(),
                  ),
              ],
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
