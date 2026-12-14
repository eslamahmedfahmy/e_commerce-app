import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/features/home_data/presentation/controller/home_cubit.dart';
import '../../../../core/services/services_locator.dart';
import '../components/page_view_component.dart';

class ProductDetailsScreen extends StatelessWidget {
  final int productId;

  ProductDetailsScreen({super.key, required this.productId});

  final PageController boardController = PageController();


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      lazy: false,
      create: (context) =>
      sl<HomeCubit>()
        ..getProductDetails(productId: productId),
      child: SafeArea(
        child: Scaffold(
          body: PageViewComponent(),
        ),
      ),
    );
  }
}
