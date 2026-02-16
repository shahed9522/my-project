import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:my_project/app/core/storage/app_storage_keys.dart';
import 'package:my_project/app/core/storage/app_storage_provider.dart';
import 'package:my_project/app/core/values/app_colors.dart';
import 'package:my_project/app/core/values/app_dimensions.dart';
import 'package:my_project/app/core/values/app_strings.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      final appStorage = ref.read(appStorageProvider);
      final isLoggedIn = appStorage.read<bool>(
        key: AppStorgeKeys.isLoggedIn,
        defaultValue: false,
      );
      if (isLoggedIn) {
        context.goNamed();
        return;
      }

      final username = appStorage.read<String?>(
        key: AppStorgeKeys.username,
        defaultValue: null,
      );
      context.goN
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.gray02,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppStrings.appName,
              style: TextStyle(
                color: AppColors.red,
                fontSize: AppDimensions.fontSize28,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
  @override
  void dispose() {
    super.dispose();
  }
}
