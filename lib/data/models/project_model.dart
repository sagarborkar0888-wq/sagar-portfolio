class ProjectModel {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String imagePath;
  final List<String> technologies;
  final List<String> features;
  final String status;
  final String category;
  final String? projectUrl;
  final String? sourceUrl;
  final bool isFeatured;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imagePath,
    required this.technologies,
    required this.features,
    required this.status,
    required this.category,
    this.projectUrl,
    this.sourceUrl,
    this.isFeatured = false,
  });
}
