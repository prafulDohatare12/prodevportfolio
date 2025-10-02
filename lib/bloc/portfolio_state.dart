import 'package:equatable/equatable.dart';

class PortfolioState extends Equatable {
  final List<String> images;
  final String? notification;
  final String? activeProject;
  final int projects;
  final int downloads;
  final int stars;

  const PortfolioState({
    required this.images,
    this.notification,
    this.activeProject,
    required this.projects,
    required this.downloads,
    required this.stars,
  });

  factory PortfolioState.initial() => const PortfolioState(
    images: [],
    notification: null,
    activeProject: null,
    projects: 0,
    downloads: 0,
    stars: 0,
  );

  PortfolioState copyWith({
    List<String>? images,
    String? notification,
    String? activeProject,
    int? projects,
    int? downloads,
    int? stars,
  }) {
    return PortfolioState(
      images: images ?? this.images,
      notification: notification,
      activeProject: activeProject,
      projects: projects ?? this.projects,
      downloads: downloads ?? this.downloads,
      stars: stars ?? this.stars,
    );
  }

  @override
  List<Object?> get props => [
    images,
    notification,
    activeProject,
    projects,
    downloads,
    stars,
  ];
}
