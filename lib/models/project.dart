class Project {
  final String id;
  final String title;
  final String shortDescription;
  final String fullDescription;
  final List<String> technologies;
  final List<String> features;
  final String? githubUrl;
  final String? apkUrl;
  final String? playStoreUrl;
  final String? liveDemoUrl;
  final String imageAsset; // path or network placeholder
  final bool isFeatured;

  const Project({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.technologies,
    required this.features,
    this.githubUrl,
    this.apkUrl,
    this.playStoreUrl,
    this.liveDemoUrl,
    required this.imageAsset,
    this.isFeatured = false,
  });
}
