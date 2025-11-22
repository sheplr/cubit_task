import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti4_cubit/features/cart/cubit/cart_cubit/cart_cubit.dart';
import '../cubit/cart_cubit/cart_state.dart';
import 'widgets/product_item_builder.dart';
import 'widgets/product_order_item.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CartCubit(),
      child: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          final cubit = CartCubit.get(context);
          return Scaffold(
            appBar: AppBar(title: Text('Cart')),
            body: Column(
              children: [
                SizedBox(
                  height: 170,
                  child: ListView.separated(
                    padding:
                        EdgeInsets.symmetric(horizontal: 20),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => InkWell(
                      onTap: () => cubit.addToCart(
                          model: cubit.products[index]),
                      child: ProductItemBuilder(
                        productModel: cubit.products[index],
                      ),
                    ),
                    separatorBuilder: (context, index) =>
                        SizedBox(width: 10),
                    itemCount: cubit.products.length,
                  ),
                ),
                SizedBox(height: 20),
                Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) =>
                        ProductOrderItem(
                      productOrderModel: cubit.cart[index],
                      onAdd: () =>
                          cubit.addQtyToItem(index: index),
                      onRemove: () =>
                          cubit.removeQtyFromItem(index: index),
                    ),
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 20),
                    itemCount: cubit.cart.length,
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0),
                  child: ElevatedButton(
                    onPressed: cubit.cart.isEmpty ? null : () {},
                    child: Text(
                        'Submit  :  ${cubit.totalPrice.toStringAsFixed(2)} \$'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
