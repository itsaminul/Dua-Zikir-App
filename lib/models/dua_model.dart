class Dua {
  final String title;
  final String arabic;
  final String bangla;
  final String reference;

  Dua({
    required this.title,
    required this.arabic,
    required this.bangla,
    required this.reference,
  });

  factory Dua.fromJson(Map<String, dynamic> json) {
    return Dua(
      title: json['title'],
      arabic: json['arabic'],
      bangla: json['bangla'],
      reference: json['reference'],
    );
  }
}
