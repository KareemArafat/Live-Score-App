import 'package:flutter/material.dart';
import 'package:live_score_app/core/localization/translations.dart';
import 'package:live_score_app/core/theme/app_images.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/core/widgets/custom_scaffold.dart';
import 'package:live_score_app/features/slider_menu/presentation/widgets/support_button.dart';

class ContactUs extends StatelessWidget {
  const ContactUs({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(t.contactTitle, style: AppStyles.heading18(context)),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, top: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.contactIntro,
                style: AppStyles.body14(context),
              ),
              SizedBox(height: 40),
              Text(
                t.getInTouch,
                style: AppStyles.body14(
                  context,
                ).copyWith(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              SupportButton(
                icon: AppImages.gmail,
                text: t.emailSupport,
                onPressed: () => openUrl(
                  url:
                      'mailto:kareemarafat72@email.com?subject=${t.emailSubject}',
                ),
              ),
              Text(
                t.emailBody,
                style: AppStyles.grayBody12(context),
              ),
              SizedBox(height: 16),
              SupportButton(
                icon: AppImages.whatsapp,
                text: t.whatsappSupport,
                onPressed: () => openUrl(url: 'https://wa.me/201066962146'),
              ),
              Text(
                t.whatsappBody,
                style: AppStyles.grayBody12(context),
              ),

              SizedBox(height: 40),
              Text(
                t.contactThanks,
                style: AppStyles.body14(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
