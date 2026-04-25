class AnalysisImageRequestBody {
  final String imageUrl;

  AnalysisImageRequestBody({required this.imageUrl});

  Map<String, dynamic> toJson() => {
    'imageUrl': imageUrl,
    'metadata': {
      'width': 0,
      'height': 0,
      'format': 'string',
      'size': 0,
      'capturedAt': DateTime.now().toIso8601String(),
    },
  };
}
