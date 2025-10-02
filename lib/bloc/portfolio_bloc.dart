import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:portfolio/bloc/portfolio_State.dart';

part 'portfolio_event.dart';

class PortfolioBloc extends Bloc<PortfolioEvent, PortfolioState> {
  Timer? _statsTimer;

  PortfolioBloc() : super(PortfolioState.initial()) {
    on<UploadImages>(_onUploadImages);
    on<ShowNotification>(_onShowNotification);
    on<DownloadResume>(_onDownloadResume);
    on<DownloadApk>(_onDownloadApk);
    on<StartStatsCounter>(_onStartStatsCounter);
  }

  void _onUploadImages(UploadImages event, Emitter<PortfolioState> emit) {
    final updated = List<String>.from(state.images)..addAll(event.images);
    emit(state.copyWith(images: updated, notification: "🎉 Image uploaded!"));
  }

  void _onShowNotification(
    ShowNotification event,
    Emitter<PortfolioState> emit,
  ) {
    emit(state.copyWith(notification: event.message));
    Future.delayed(const Duration(seconds: 3), () {
      emit(state.copyWith(notification: null));
    });
  }

  void _onDownloadResume(DownloadResume event, Emitter<PortfolioState> emit) {
    emit(state.copyWith(notification: "📄 Preparing resume..."));
    Future.delayed(const Duration(seconds: 2), () {
      emit(state.copyWith(notification: "✅ Resume downloaded!"));
    });
  }

  void _onDownloadApk(DownloadApk event, Emitter<PortfolioState> emit) {
    emit(
      state.copyWith(
        activeProject: event.projectName,
        notification: "🚀 Downloading ${event.projectName} APK...",
      ),
    );
    Future.delayed(const Duration(seconds: 3), () {
      emit(
        state.copyWith(
          activeProject: null,
          notification: "✨ ${event.projectName} APK ready!",
        ),
      );
    });
  }

  void _onStartStatsCounter(
    StartStatsCounter event,
    Emitter<PortfolioState> emit,
  ) {
    _statsTimer?.cancel();
    _statsTimer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      int projects = state.projects < 47 ? state.projects + 1 : 47;
      int downloads = state.downloads < 12500 ? state.downloads + 250 : 12500;
      int stars = state.stars < 850 ? state.stars + 17 : 850;

      emit(
        state.copyWith(projects: projects, downloads: downloads, stars: stars),
      );

      if (projects == 47 && downloads == 12500 && stars == 850) {
        _statsTimer?.cancel();
      }
    });
  }

  @override
  Future<void> close() {
    _statsTimer?.cancel();
    return super.close();
  }
}
