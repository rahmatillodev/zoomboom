import 'package:zoom_boom/core/di/dependency_factory.dart';
import 'package:zoom_boom/features/auth/data/data_source/onboarding_data_source.dart';
import 'package:zoom_boom/features/auth/data/repository/onboarding_repository_impl.dart';
import 'package:zoom_boom/features/auth/domain/repository/onboarding_repository.dart';

final class OnboardingRepositoryFactory extends AsyncDependencyFactory<OnboardingRepository> {
  @override
  Future<OnboardingRepository> create() async {
    final dataSource = OnboardingDataSourceImpl();
    return OnboardingRepositoryImpl(dataSource);
  }
}
