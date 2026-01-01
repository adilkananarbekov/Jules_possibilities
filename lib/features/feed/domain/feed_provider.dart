import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinterest_clone/core/network/dio_client.dart';
import 'package:pinterest_clone/data/datasources/pixabay_remote_ds.dart';
import 'package:pinterest_clone/data/repositories/feed_repository.dart';
import 'package:pinterest_clone/features/feed/domain/feed_notifier.dart';
import 'package:pinterest_clone/features/feed/domain/feed_state.dart';

// Network
final dioClientProvider = Provider<DioClient>((ref) => DioClient());
final dioProvider = Provider<Dio>((ref) => ref.watch(dioClientProvider).dio);

// Data Source
final pixabayRemoteDataSourceProvider = Provider<PixabayRemoteDataSource>((ref) {
  return PixabayRemoteDataSource(ref.watch(dioProvider));
});

// Repository
final feedRepositoryProvider = Provider<FeedRepository>((ref) {
  return FeedRepository(ref.watch(pixabayRemoteDataSourceProvider));
});

// Notifier
final feedProvider = StateNotifierProvider<FeedNotifier, FeedState>((ref) {
  return FeedNotifier(ref.watch(feedRepositoryProvider));
});
