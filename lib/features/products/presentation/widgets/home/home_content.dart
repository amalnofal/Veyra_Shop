import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/responsive.dart';
import '../../cubit/home_cubit.dart';
import '../../cubit/home_state.dart';
import '../common/product_carousel.dart';
import 'category_strip.dart';
import 'home_hero.dart';
import 'home_section.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key, required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context) {
    final hero = state.hero;

    return RefreshIndicator(
      onRefresh: context.read<HomeCubit>().refresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 28),
        children: [
          if (hero != null)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.pagePadding),
              child: HomeHero(product: hero),
            ),
          HomeSection(
            label: 'EXPLORE',
            title: 'Shop by category',
            actionLabel: 'View all',
            onAction: () => context.go('/categories'),
            child: CategoryStrip(
              categories: state.categories.take(7).toList(),
              thumbnails: state.thumbnails,
            ),
          ),
          HomeSection(
            label: 'HANDPICKED',
            title: 'Featured products',
            actionLabel: 'Shop all',
            onAction: () => context.push('/products'),
            child: ProductCarousel(products: state.featured),
          ),
          HomeSection(
            label: "TODAY'S DEALS",
            title: 'Special offers',
            actionLabel: 'Shop all',
            onAction: () => context.push('/products'),
            child: ProductCarousel(products: state.deals),
          ),
        ],
      ),
    );
  }
}
