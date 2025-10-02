part of 'portfolio_bloc.dart';

abstract class PortfolioEvent extends Equatable {
  const PortfolioEvent();
  @override
  List<Object?> get props => [];
}

class UploadImages extends PortfolioEvent {
  final List<String> images;
  const UploadImages(this.images);
}

class ShowNotification extends PortfolioEvent {
  final String message;
  const ShowNotification(this.message);
}

class DownloadResume extends PortfolioEvent {}

class DownloadApk extends PortfolioEvent {
  final String projectName;
  const DownloadApk(this.projectName);
}

class StartStatsCounter extends PortfolioEvent {}
