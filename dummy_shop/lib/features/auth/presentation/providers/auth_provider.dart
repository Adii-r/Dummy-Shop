import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/datasources/auth_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/get_current_user.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';

final dioProvider = Provider<Dio>((ref) {
  return DioClient().dio;
});

final authDatasourceProvider = Provider<AuthDataSource>((ref) {
  return AuthDataSource(
    ref.read(dioProvider),
  );
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    ref.read(authDatasourceProvider),
  );
});

final loginProvider = Provider<Login>((ref) {
  return Login(
    ref.read(authRepositoryProvider),
  );
});

final logoutProvider = Provider<Logout>((ref) {
  return Logout(
    ref.read(authRepositoryProvider),
  );
});

final currentUserProvider = FutureProvider<UserEntity?>((ref) async {
  final getCurrentUser = ref.read(getCurrentUserProvider);
  return await getCurrentUser();
});

final getCurrentUserProvider = Provider<GetCurrentUser>((ref) {
  return GetCurrentUser(
    ref.read(authRepositoryProvider),
  );
});