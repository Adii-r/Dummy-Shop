import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../data/datasources/onboarding_datasource.dart';
import '../../data/repositories/onboarding_repository_impl.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../../domain/usecases/complete_onboarding.dart';
import '../../domain/usecases/get_onboarding_status.dart';

final onboardingPageProvider = StateProvider<int>((ref) => 0);

final onboardingDatasourceProvider =
Provider<OnboardingDataSource>((ref) {
  return OnboardingDataSource();
});

final onboardingRepositoryProvider =
Provider<OnboardingRepository>((ref) {
  return OnboardingRepositoryImpl(
    ref.read(onboardingDatasourceProvider),
  );
});

final completeOnboardingProvider =
Provider<CompleteOnboarding>((ref) {
  return CompleteOnboarding(
    ref.read(onboardingRepositoryProvider),
  );
});

final getOnboardingStatusProvider =
Provider<GetOnboardingStatus>((ref) {
  return GetOnboardingStatus(
    ref.read(onboardingRepositoryProvider),
  );
});