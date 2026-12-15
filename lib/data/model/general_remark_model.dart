class GeneralRemarkModel {
  final String remarkedBy;
  final String description;
  final List<String> tags;
  final DateTime? remarkDate;
  final int readByCount;

  const GeneralRemarkModel({
    required this.remarkedBy,
    required this.description,
    required this.tags,
    this.remarkDate,
    required this.readByCount,
  });

  factory GeneralRemarkModel.fromJson(Map<String, dynamic> json) {
    return GeneralRemarkModel(
      remarkedBy: json['remarkedBy']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      tags: (json['tags'] as List? ?? [])
          .map((tag) => tag.toString())
          .toList(),
      remarkDate: DateTime.tryParse(
        json['remarkDate']?.toString() ?? '',
      ),
      readByCount: (json['readByCount'] as num?)?.toInt() ?? 0,
    );
  }
}