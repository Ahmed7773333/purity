import 'package:flutter/material.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';

class PolicyPage extends StatelessWidget {
  const PolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SizedBox(
        width: context.width,
        height: context.height,
        child: Stack(
          alignment: Alignment.topLeft,
          children: [
            Container(
              height: 300,
              width: context.width,
              margin: const EdgeInsets.only(top: 50),
              padding: const EdgeInsets.only(top: 10),
              alignment: Alignment.topCenter,
              decoration: const BoxDecoration(
                color: AppColors.sheetColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(70),
                  topRight: Radius.circular(70),
                ),
              ),
              child: Text(
                'سياسة الشروط والإستخدام',
                style: AppThemes.textStyle_12.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              top: 100,
              child: Container(
                height: context.height - 180,
                width: context.width,
                margin: const EdgeInsets.only(top: 50),
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 25,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.backgroungColor_4,
                  borderRadius: BorderRadius.circular(70),
                ),
                child: const SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      PolicyItemWidget(
                        number: '1',
                        text:
                            'يمكنك إستبدال الزجاجات البلاستيكية الشفافة بالإضافة إلي عبوات الكانز الفارغة مع الزيت المستعمل فقط ، ولا يمكنك تبديل مخلفات البلاستك الشفافة أو عبوات الكانز الفارغة فقط.',
                      ),
                      PolicyItemWidget(
                        number: '2',
                        text: 'تبدأ كمية التبديل من ٣ كيلو تصاعديا ..',
                      ),
                      PolicyItemWidget(
                        number: '3',
                        text:
                            'إربح الهدايا عند دعوة أصدقاء للتخلص من المخلفات معا، و لا يشترط أن يقوم الأصدقاء لإجراء طلب تبديل مخلفات.',
                      ),
                      PolicyItemWidget(
                        number: '4',
                        text:
                            'مع كل دعوة صديق، تقدر تلف عجلة الحظ و تكسب هدايا كتييير متنوعة.',
                      ),
                      PolicyItemWidget(
                        number: '5',
                        text:
                            'الإستفادة بالهدية الترحيبية يكون لاول مرة عند اجراء طلب تبديل مخلفات او زيت طعام مستعمل فقط',
                      ),
                      PolicyItemWidget(
                        number: '6',
                        text:
                            'يرجي كتابة العنوان بشكل واضح، مع وضع الموقع الجغرافي لسهولة وصول مندوب الشركة.',
                      ),
                      PolicyItemWidget(
                        number: '7',
                        text:
                            'يمكنك تعديل كمية الزيت او المخلفات قبل الضغط علي تأكيد الطلب في الفاتورة.',
                      ),
                      PolicyItemWidget(
                        number: '8',
                        text:
                            'في حالة اختلاف كمية الزيت او المخلفات المعروضة عند الاستلام يتم اضافة سعرها في المحفظة في حالة الزيادة',
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Positioned(
            //   top: 130,
            //   left: -30,
            //   child: Image.asset('assets/images/man.png', height: 250),
            // ),
          ],
        ),
      ),
    );
  }
}

class PolicyItemWidget extends StatelessWidget {
  final String number;
  final String text;

  const PolicyItemWidget({
    super.key,
    required this.number,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: AppThemes.textStyle_14
                  .copyWith(height: 1.5, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
