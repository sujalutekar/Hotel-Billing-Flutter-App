// ignore_for_file: use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hotel_billing/core/provider/current_usermodel.dart';
import 'package:hotel_billing/features/admin/view/widgets/category_tile.dart';
import 'package:hotel_billing/features/admin/view/widgets/dish_tile.dart';
import 'package:hotel_billing/features/admin/viewmodel/menu_viewmodel.dart';
import 'package:hotel_billing/features/auth/model/user_model.dart';
import 'package:provider/provider.dart';

class ManageMenuPage extends StatefulWidget {
  static const String routeName = '/manage-menu';

  const ManageMenuPage({super.key});

  @override
  State<ManageMenuPage> createState() => _ManageMenuPageState();
}

class _ManageMenuPageState extends State<ManageMenuPage> {
  bool addTextfield = false;

  final TextEditingController categoryController = TextEditingController();
  final TextEditingController dishNameController = TextEditingController();
  final TextEditingController dishPriceController = TextEditingController();

  void _showEditDishBottomSheet(
    String categoryId,
    String hotelId,
    MenuViewmodel menuViewmodel,
    String dishName,
    String dishPrice,
  ) {
    dishNameController.text = dishName;
    dishPriceController.text = dishPrice;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            SizedBox(height: 20),

            // Title
            Text(
              'Edit this Dish',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // Dish Name Field
            TextField(
              controller: dishNameController,
              onTapOutside: (_) => FocusScope.of(context).unfocus(),
              decoration: InputDecoration(
                // labelText: 'Dish Name',
                hintText: 'Enter dish name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.blue),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            SizedBox(height: 16),

            // Dish Price Field
            TextField(
              controller: dishPriceController,
              keyboardType: TextInputType.number,
              onTapOutside: (_) => FocusScope.of(context).unfocus(),
              decoration: InputDecoration(
                // labelText: 'Dish Price',
                hintText: 'Enter dish price',
                prefixText: '₹ ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.blue),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      if (dishNameController.text.trim().isNotEmpty &&
                          dishPriceController.text.trim().isNotEmpty) {
                        try {
                          final dishPrice = double.parse(
                            dishPriceController.text.trim(),
                          );

                          await menuViewmodel.editSingleDish(
                            context: context,
                            hotelId: hotelId,
                            categoryId: categoryId,
                            dishName: dishNameController.text.trim(),
                            dishPrice: dishPrice,
                          );

                          Navigator.pop(context);
                        } catch (e) {
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Error in editing the dish'),
                              backgroundColor: Colors.red.shade400,
                            ),
                          );
                        }
                      } else {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Please fill in all fields'),
                            backgroundColor: Colors.red.shade400,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text('Confirm'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAddDishBottomSheet(
    String categoryId,
    String hotelId,
    MenuViewmodel menuViewmodel,
  ) {
    // Clear controllers
    dishNameController.clear();
    dishPriceController.clear();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            SizedBox(height: 20),

            // Title
            Text(
              'Add New Dish',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // Dish Name Field
            TextField(
              controller: dishNameController,
              onTapOutside: (_) => FocusScope.of(context).unfocus(),
              decoration: InputDecoration(
                // labelText: 'Dish Name',
                hintText: 'Enter dish name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.blue),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            SizedBox(height: 16),

            // Dish Price Field
            TextField(
              controller: dishPriceController,
              keyboardType: TextInputType.number,
              onTapOutside: (_) => FocusScope.of(context).unfocus(),
              decoration: InputDecoration(
                // labelText: 'Dish Price',
                hintText: 'Enter dish price',
                prefixText: '₹ ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.blue),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      if (dishNameController.text.trim().isNotEmpty &&
                          dishPriceController.text.trim().isNotEmpty) {
                        try {
                          final dishPrice = double.parse(
                            dishPriceController.text.trim(),
                          );

                          await menuViewmodel.addDishToCategory(
                            context: context,
                            hotelId: hotelId,
                            categoryId: categoryId,
                            dishName: dishNameController.text.trim(),
                            dishPrice: dishPrice,
                          );

                          Navigator.pop(context);
                        } catch (e) {
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please enter a valid price'),
                              backgroundColor: Colors.red.shade400,
                            ),
                          );
                        }
                      } else {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Please fill in all fields'),
                            backgroundColor: Colors.red.shade400,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text('Add Dish'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    categoryController.dispose();
    dishNameController.dispose();
    dishPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final UserModel currentUsermodel = Provider.of<CurrentUsermodel>(
      context,
    ).userModel;
    final MenuViewmodel menuViewmodel = Provider.of<MenuViewmodel>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Menu')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hotel ID: ${currentUsermodel.hotelId}',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              addTextfield
                  ? TextField(
                      controller: categoryController,
                      decoration: InputDecoration(
                        hintText: 'Enter Category Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.white30,
                        hintStyle: TextStyle(color: Colors.grey.shade600),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                      ),
                      onSubmitted: (_) {
                        menuViewmodel.addNewCategory(
                          context: context,
                          categoryName: categoryController.text.trim(),
                          hotelId: currentUsermodel.hotelId,
                        );

                        setState(() {
                          addTextfield = false;
                        });
                      },
                    )
                  : Center(
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            addTextfield = true;
                          });
                        },
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            Colors.blue.shade100,
                          ),
                          foregroundColor: WidgetStatePropertyAll(Colors.black),
                        ),
                        child: Text('Add Food Category'),
                      ),
                    ),

              StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('hotels')
                    .doc(currentUsermodel.hotelId)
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
                      return Column(
                        children: [
                          const SizedBox(height: 10),
                          const Divider(color: Colors.black),
                          const SizedBox(height: 10),
                          CategoryTile(
                            categoryName: category.data()['categoryName'],
                            onPressed: () {
                              _showAddDishBottomSheet(
                                category.id,
                                currentUsermodel.hotelId,
                                menuViewmodel,
                              );
                            },
                          ),
                          // const SizedBox(height: 10),
                          StreamBuilder(
                            stream: FirebaseFirestore.instance
                                .collection('hotels')
                                .doc(currentUsermodel.hotelId)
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
                                return ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: dishes.length,
                                  itemBuilder: (context, index) {
                                    final oneDish = dishes[index];
                                    return DishTile(
                                      dishName: oneDish['dishName'],
                                      dishPrice: oneDish['dishPrice']
                                          .toString(),
                                      onPressed: () {
                                        _showEditDishBottomSheet(
                                          category.id,
                                          currentUsermodel.hotelId,
                                          menuViewmodel,
                                          oneDish['dishName'],
                                          oneDish['dishPrice'].toString(),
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
    );
  }
}
