import '../../domain/repositories/onboarding_repository.dart';
import '../datasources/onboarding_datasource.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingDataSource dataSource;

  OnboardingRepositoryImpl(this.dataSource);

  @override
  Future<void> completeOnboarding() async {
    await dataSource.saveOnboardingSeen();
  }

  @override
  Future<bool> hasSeenOnboarding() async {
    return await dataSource.hasSeenOnboarding();
  }
}