import 'package:flutter/material.dart';
import 'package:hotel_billing/features/admin/view/widgets/custom_textfield.dart';
import 'package:hotel_billing/features/admin/viewmodel/branch_viewmodel.dart';
import 'package:provider/provider.dart';

class AddNewBranchPage extends StatefulWidget {
  static const String routeName = '/add-new-branch';

  const AddNewBranchPage({super.key});

  @override
  State<AddNewBranchPage> createState() => _AddNewBranchPageState();
}

class _AddNewBranchPageState extends State<AddNewBranchPage> {
  final TextEditingController branchNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController hotelIdController = TextEditingController();

  @override
  void dispose() {
    branchNameController.dispose();
    addressController.dispose();
    hotelIdController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final branchViewmodel = Provider.of<BranchViewmodel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Add New Branch')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomTextfield(
              heading: 'Branch Name',
              hintText: 'Enter your hotel name',
              controller: branchNameController,
              keyboardType: TextInputType.text,
            ),
            SizedBox(height: 12),

            CustomTextfield(
              heading: 'Address',
              hintText: 'Dhanori, Pune',
              controller: addressController,
              keyboardType: TextInputType.text,
            ),
            SizedBox(height: 12),

            CustomTextfield(
              heading: 'Branch Code',
              hintText: '0000',
              controller: hotelIdController,
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),

            GestureDetector(
              onTap: () {
                branchViewmodel.addNewBranch(
                  context: context,
                  branchName: branchNameController.text.trim(),
                  address: addressController.text.trim(),
                  hotelId: hotelIdController.text.trim(),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.lightBlue.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    'Add Branch',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
