import 'package:ecomerce_app/common/widgets/login_signup/form_divider.dart';
import 'package:ecomerce_app/common/widgets/login_signup/social_buttons.dart';
import 'package:ecomerce_app/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:flutter/material.dart';

import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.deafaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              Text(
                TTextStrings.signupTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              /// Form
              const TSignupForm(),
              const SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              /// Divider
              // ignore: prefer_const_constructors
              TFormDivider(dividerText: TTextStrings.orSignUpWith),
              const SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              /// Social Buttons
              const TSocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
