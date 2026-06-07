class Project {
  final String title;
  final String category;
  final String description;
  final List<String> features;
  final List<String> tags;
  final String? imagePath;
  final List<String>? screenshots;
  final String? projectUrl;
  final String? githubUrl;
  final String? androidUrl;
  final String? iosUrl;
  final bool isWorkInProgress;

  const Project({
    required this.title,
    required this.category,
    required this.description,
    required this.features,
    required this.tags,
    this.imagePath,
    this.screenshots,
    this.projectUrl,
    this.githubUrl,
    this.androidUrl,
    this.iosUrl,
    this.isWorkInProgress = false,
  });
}
