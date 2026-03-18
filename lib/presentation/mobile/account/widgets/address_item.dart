import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/auth_text_fields.dart';

class AddressItem extends StatefulWidget {
  const AddressItem({
    Key? key,
  }) : super(key: key);

  @override
  State<AddressItem> createState() => _AddressItemState();
}

class _AddressItemState extends State<AddressItem> {
  bool isEdit = false;
  TextEditingController addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Text(
              AppStrings.address,
              style: AppThemes.textStyle_12,
            ),
            const Spacer(),
            (LocalData.data.getUser.address == null ||
                    LocalData.data.getUser.address!.isEmpty)
                ? InkWell(
                    onTap: () {
                      setState(() {
                        isEdit = true;
                      });
                    },
                    child: const Row(
                      children: [
                        Text(
                          AppStrings.add,
                          style: AppThemes.textStyle_12,
                        ),
                        Icon(
                          Icons.add,
                          size: 30,
                          color: AppColors.primaryColor,
                        ),
                      ],
                    ),
                  )
                : InkWell(
                    onTap: () {
                      setState(() {
                        isEdit = true;
                      });
                    },
                    child: const Row(
                      children: [
                        Text(
                          AppStrings.edit,
                          style: AppThemes.textStyle_12,
                        ),
                        Icon(
                          Icons.edit_note_rounded,
                          size: 30,
                          color: AppColors.primaryColor,
                        ),
                      ],
                    ),
                  ),
          ],
        ),
        const SizedBox(height: 10),
        isEdit
            ? Row(
                children: [
                  Expanded(
                    child: AddressTextField(
                      addressController: addressController,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          isEdit = false;
                        });
                      },
                      icon: const Icon(
                        Icons.check_rounded,
                        size: 30,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ],
              )
            : (LocalData.data.getUser.address == null ||
                    LocalData.data.getUser.address!.isEmpty)
                ? const SizedBox()
                : Text(
                    LocalData.data.getUser.address!.first.address ?? '',
                    style: AppThemes.textStyle_1(16),
                  ),
      ],
    );
  }
}
