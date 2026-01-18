import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gyawun_video/applications/onboarding/onboarding_cubit.dart';
import 'package:gyawun_video/applications/onboarding/onboarding_state.dart';
import 'package:gyawun_video/core/di/service_locator.dart';
import 'package:gyawun_video/presentation/shell/app_shell.dart';
import 'package:yaru/yaru.dart';

import '../../app/app.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(sl(), sl())..start(),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatelessWidget {
  const _OnboardingView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocConsumer<OnboardingCubit, OnboardingState>(
          listener: (context, state) {
            if (state is OnboardingSuccess) {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const App(home: AppShell())),
              );
            }
          },
          builder: (context, state) {
            if (state is OnboardingLoading) {
              return const CircularProgressIndicator();
            }

            if (state is OnboardingFailure) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.message),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: context.read<OnboardingCubit>().start,
                    child: const Text('Retry'),
                  ),
                ],
              );
            }

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(YaruIcons.video, size: 64),
                SizedBox(height: 16),
                Text('Preparing Gyawun Video'),
              ],
            );
          },
        ),
      ),
    );
  }
}
