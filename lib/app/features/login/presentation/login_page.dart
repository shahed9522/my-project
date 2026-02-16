import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:my_project/app/core/values/app_dimensions.dart';
import 'package:my_project/app/core/values/app_strings.dart';
import 'package:my_project/app/core/values/constant/app_constant.dart';
import 'package:my_project/app/features/login/presentation/hooks/login_email_hook.dart';
import 'package:my_project/app/features/login/presentation/hooks/login_password_hook.dart';
import 'package:my_project/app/global_widgets/app_button_widget.dart';
import 'package:my_project/app/global_widgets/app_icon_widget.dart';
import 'package:my_project/app/global_widgets/app_text_field_widget.dart';

import '../../../core/values/app_colors.dart';

class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailTextEditingController = useLoginEmail(
      ref: ref,
      initialText: kDebugMode ? AppStrings.email : AppConstant.emptyString,
    );
    final passwordTextEditingController = useLoginPassword(
      ref: ref,
      initialText: kDebugMode ? AppStrings.password : AppConstant.emptyString,
    );

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.topRight,
            colors: [AppColors.red, AppColors.gray02],
          ),
        ),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                AppStrings.login,
                style: TextStyle(
                  color: AppColors.gray02,
                  fontSize: AppDimensions.fontSize28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              //Space
              const Gap(AppDimensions.paddingOrMargin40),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //Icon
                  AppIconWidget(
                    iconData: Icons.email_outlined,
                    size: AppDimensions.iconSize30,
                    color: AppColors.gray02,
                  ),
                  //Space
                  const Gap(AppDimensions.paddingOrMargin06),

                  //Email
                  Expanded(
                    child: AppTextFieldWidget(
                      textEditingController: emailTextEditingController,
                    ),
                  ),
                ],
              ),
              //Space
              const Gap(AppDimensions.paddingOrMargin40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  //Icon
                  AppIconWidget(
                    iconData: Icons.lock_outline_rounded,
                    size: AppDimensions.iconSize30,
                    color: AppColors.gray02,
                  ),
                  //Space
                  const Gap(AppDimensions.paddingOrMargin06),

                  //Password
                  Expanded(
                    child: HookBuilder(
                      builder: (BuildContext context) {
                        final isPasswordShownState = useState<bool>(false);
                        return AppTextFieldWidget(
                          textEditingController: passwordTextEditingController,
                          obscureText: !isPasswordShownState.value,
                          inputDecoration: InputDecoration(
                            suffixIcon: AppIconWidget(
                              iconData: !isPasswordShownState.value
                                  ? Icons.visibility_rounded
                                  : Icons.visibility_off_rounded,
                              onTap: () {
                                isPasswordShownState.value = !isPasswordShownState.value;
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              //Space
              const Gap(AppDimensions.paddingOrMargin100),
              //Button
              AppButtonWidget(
                textStyle: TextStyle(
                  color: AppColors.gray02,
                  fontStyle: FontStyle.italic,
                  fontSize: AppDimensions.fontSize24,
                ),
                text: AppStrings.login,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
