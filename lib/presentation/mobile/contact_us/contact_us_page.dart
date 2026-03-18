import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:url_launcher/url_launcher.dart';

class ContactUsPage extends StatelessWidget {
  const ContactUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          injections.inj<GetContactsBloc>()..add(GetAllContactsEvent()),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset('assets/images/contact-us-banner.png'),
                const SizedBox(height: 25),
                Container(
                  height: 55,
                  width: 250,
                  decoration: const BoxDecoration(
                    color: AppColors.lightGreenColor,
                  ),
                  child: Center(
                    child: Text(
                      'تواصل معنا عبر الوسائل الاتيه',
                      style: AppThemes.textStyle_1(18),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: BlocBuilder<GetContactsBloc, GetContactsState>(
                    builder: (context, state) {
                      if (state is LoadedContactsState) {
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 20,
                            childAspectRatio: 1,
                          ),
                          itemCount: state.contacts.length,
                          itemBuilder: (context, index) {
                            return _buildContactItem(state.contacts[index]);
                          },
                        );
                      } else if (state is LoadingContactsState) {
                        return const LoadingWidget();
                      }
                      return const SizedBox();
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactItem(dynamic contact) {
    String type = contact.type;
    String value = contact.value;
    String iconAsset = '';
    IconData? iconData;
    Color color = AppColors.primaryColor;

    switch (type) {
      case 'phone':
        iconData = Icons.phone_in_talk;
        color = Colors.green;
        break;
      case 'whatsapp':
        iconAsset = 'assets/images/Icon awesome-whatsapp.png';
        color = const Color(0xFF25D366);
        break;
      case 'facebook':
        iconAsset = 'assets/images/Icon awesome-facebook-square.png';
        color = const Color(0xFF1877F2);
        break;
      case 'linkedin':
        iconAsset = 'assets/images/Icon awesome-linkedin.png';
        color = const Color(0xFF0077B5);
        break;
      case 'youtube':
        iconAsset = 'assets/images/youtube.png';
        color = const Color(0xFFFF0000);
        break;
      case 'tiktok':
        iconAsset = 'assets/images/tiktok1.png';
        color = Colors.black;
        break;
      case 'instgram':
        iconAsset = 'assets/images/instagram.png';
        color = const Color(0xFFE1306C);
        break;
      case 'website':
        iconAsset = 'assets/images/purity_logo.png';
        color = Colors.blueGrey;
        break;
      case 'mail':
        iconAsset = 'assets/images/Icon simple-gmail.png';
        color = const Color(0xFFEA4335);
        break;
      default:
        iconData = Icons.link;
        color = AppColors.primaryColor;
    }

    return InkWell(
      onTap: () async {
        Uri uri;
        if (type == 'phone') {
          uri = Uri(scheme: 'tel', path: value);
        } else if (type == 'mail') {
          uri = Uri(scheme: 'mailto', path: value);
        } else {
          if (!value.startsWith('http')) {
            value = 'https://$value';
          }
          uri = Uri.parse(value);
        }

        // Specific handling for WhatsApp if needed, but url_launcher usually handles https://wa.me links
        // If value is just number for whatsapp, might need 'https://wa.me/$value'

        try {
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        } catch (e) {
          debugPrint('Error launching url: $e');
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: iconAsset.isNotEmpty
              ? Image.asset(
                  iconAsset,
                  width: 80,
                  height: 80,
                  // color: color, // Optional: Apply color filter if assets are monochrome, otherwise keep original
                )
              : Icon(
                  iconData,
                  size: 50,
                  color: color,
                ),
        ),
      ),
    );
  }
}
