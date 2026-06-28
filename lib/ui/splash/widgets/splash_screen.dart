import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:soldier_assistant_application/routing/routes.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';
import 'package:soldier_assistant_application/ui/splash/view_model/splash_view_model.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(splashViewModelProvider, (previous, next) {
      if (next.hasData == null) return;
      if (next.hasData == true) {
        context.go(Routes.home.path);
      } else {
        context.go(Routes.onBoarding.path);
      }
    });

    return Scaffold(
      backgroundColor: context.colors.surfaceVariant,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            mainAxisSize: .max,
            spacing: 24,
            children: [
              ClipRRect(
                borderRadius: .circular(12),
                child: Image.asset(
                  'assets/images/soldier.png',
                  height: 120,
                  width: 120,
                ),
              ),
              Text(
                context.l10n.appName,
                style: context.textTheme.headlineLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
