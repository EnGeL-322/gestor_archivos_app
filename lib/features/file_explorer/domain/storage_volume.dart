class StorageVolume {
  const StorageVolume({
    required this.name,
    required this.usedLabel,
    required this.totalLabel,
    required this.progress,
  });

  final String name;
  final String usedLabel;
  final String totalLabel;
  final double progress;
}
