import 'dart:async';
import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/circular_button.dart';

class SelectQuantityWidget extends StatefulWidget {
  const SelectQuantityWidget({
    Key? key,
    required this.quantityController,
    required this.totalPriceController,
  }) : super(key: key);
  final TextEditingController quantityController;
  final TextEditingController totalPriceController;
  @override
  State<SelectQuantityWidget> createState() => _SelectQuantityWidgetState();
}

class _SelectQuantityWidgetState extends State<SelectQuantityWidget> {
  Timer? timer;
  @override
  Widget build(BuildContext context) {
    widget.totalPriceController.text =
        '${int.parse(widget.quantityController.text) * LocalData.data.oilPrice}';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SquareButton(
              icon: Icons.add,
              onLongPressStart: (d) {
                timer =
                    Timer.periodic(const Duration(milliseconds: 20), (timer) {
                  counter(1);
                });
              },
              onPressed: () {
                counter(1);
              },
              onLongPressEnd: (d) {
                if (timer != null) {
                  timer!.cancel();
                }
              },
            ),
            SquareButton(
              icon: Icons.remove,
              onLongPressStart: (d) {
                timer =
                    Timer.periodic(const Duration(milliseconds: 20), (timer) {
                  counter(-1);
                });
              },
              onPressed: () {
                counter(-1);
              },
              onLongPressEnd: (d) {
                if (timer != null) {
                  timer!.cancel();
                }
              },
            ),
          ],
        ),
        Container(
          height: 70,
          width: 70,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                color: Colors.black26,
                offset: Offset(1, 5),
              ),
            ],
          ),
          child: Center(
            child: Text(
              widget.quantityController.text,
              style: AppThemes.textStyle_18,
            ),
          ),
        ),
        Container(
          height: 30,
          width: 30,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryColor,
          ),
          child: const Icon(
            Icons.arrow_forward,
            color: AppColors.backgroungColor,
            size: 27,
          ),
        ),
        Container(
          height: 50,
          width: 125,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                blurRadius: 10,
                color: Colors.black26,
                offset: Offset(1, 5),
              ),
            ],
          ),
          child: FittedBox(
            child: Center(
              child: Text(
                '${widget.totalPriceController.text} ${AppStrings.coin}',
                style: AppThemes.textStyle_11,
              ),
            ),
          ),
        )
      ],
    );
  }

  void counter(int count) {
    return setState(() {
      int currentQuantity = int.parse(widget.quantityController.text);
      if (currentQuantity + count < 3) return; // Prevent negative values

      widget.quantityController.text = (currentQuantity + count).toString();

      // Recalculate total price
      widget.totalPriceController.text =
          '${int.parse(widget.quantityController.text) * LocalData.data.oilPrice}';
    });
  }
}
