// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hotel_billing/core/provider/current_usermodel.dart';
import 'package:hotel_billing/core/utils.dart';
import 'package:hotel_billing/features/home/view/pages/profile_page.dart';
import 'package:hotel_billing/features/home/view/widgets/app_drawer.dart';
import 'package:hotel_billing/features/home/view/widgets/home_category_tile.dart';
import 'package:hotel_billing/features/home/view/widgets/home_dish_tile.dart';
import 'package:hotel_billing/features/home/viewmodel/home_viewmodel.dart';
import 'package:hotel_billing/features/home/viewmodel/cart_viewmodel.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  static const String routeName = '/home';
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUsermodel = Provider.of<CurrentUsermodel>(context);
    final homeViewmodel = Provider.of<HomeViewmodel>(context);

    final cart = context.read<CartViewmodel>();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade50,
        title: Text('Hotel ${homeViewmodel.currentHotelData?['branchName']}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.of(context).pushNamed(HomeProfilePage.routenName);
            },
          ),
        ],
      ),
      drawer: AppDrawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              const SizedBox(height: 16),
              Center(
                child: Text(
                  'Welcome Back ${currentUsermodel.userModel.name}',
                  style: TextStyle(fontSize: 20),
                ),
              ),
              StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('hotels')
                    .doc(currentUsermodel.userModel.hotelId)
                    .collection('menu')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(child: Text('No menu found.'));
                  }
                  final categories = snapshot.data!.docs;

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final categoryName = categories[index]['categoryName'];
                      // log(category.data().toString());
                      return Column(
                        children: [
                          HomeCategoryTile(
                            categoryName: category.data()['categoryName'],
                          ),
                          const SizedBox(height: 10),
                          StreamBuilder(
                            stream: FirebaseFirestore.instance
                                .collection('hotels')
                                .doc(currentUsermodel.userModel.hotelId)
                                .collection('menu')
                                .doc(categoryName)
                                .collection('dishes')
                                .snapshots(),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return Center(
                                  child: CircularProgressIndicator(),
                                );
                              } else if (snapshot.hasError) {
                                return Center(
                                  child: Text('Error: ${snapshot.error}'),
                                );
                              } else if (!snapshot.hasData ||
                                  snapshot.data!.docs.isEmpty) {
                                return Center(child: Text('No dishes found.'));
                              }

                              final dishes = snapshot.data!.docs;

                              // Safe logging - only log if dishes exist
                              if (dishes.isNotEmpty) {
                                // log(
                                //   dishes[0].data()['dishName'],
                                //   name: 'Dishes',
                                // );

                                return ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: dishes.length,
                                  itemBuilder: (context, index) {
                                    final oneDish = dishes[index];
                                    return HomeDishTile(
                                      dishName: oneDish['dishName'],
                                      dishPrice: oneDish['dishPrice']
                                          .toString(),
                                      onPressed: () {
                                        cart.addItem(
                                          dishName: oneDish['dishName'],
                                          dishPrice:
                                              (oneDish['dishPrice'] as num)
                                                  .toDouble(),
                                        );
                                      },
                                    );
                                  },
                                );
                              }

                              // if dish is empty return nothing
                              return Text('');
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Consumer<CartViewmodel>(
        builder: (context, cart, child) {
          if (cart.isEmpty) {
            return SizedBox.shrink();
          }

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ...cart.items.map(
                    (item) => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(item.dishName)),
                        Text('₹ ${item.dishPrice.toStringAsFixed(2)}'),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(Icons.remove_circle_outline),
                              onPressed: () => cart.decrement(item.dishName),
                            ),
                            Text(item.quantity.toString()),
                            IconButton(
                              icon: Icon(Icons.add_circle_outline),
                              onPressed: () => cart.increment(item.dishName),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete_outline),
                              onPressed: () => cart.remove(item.dishName),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total: ₹ ${cart.totalAmount.toStringAsFixed(2)}',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      ElevatedButton.icon(
                        icon: Icon(Icons.check),
                        label: Text('Submit Order'),
                        onPressed: () async {
                          try {
                            // final user = currentUsermodel.userModel;
                            final ok = await cart.submitOrder(
                              context: context,
                              hotelId: currentUsermodel.userModel.hotelId,
                            );
                            if (ok) {
                              showSuccessSnackBar(context, 'Order submitted');
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Failed to submit order'),
                                ),
                              );
                            }
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Failed: $e')),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
