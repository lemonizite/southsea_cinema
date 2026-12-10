class Movie {
  final String id;
  final String title;
  final String synopsis;
  final String ageRating;
  final String screeningTime;
  final String posterImagePath;
  final double ticketPrice;

  const Movie({
    required this.id,
    required this.title,
    required this.synopsis,
    required this.ageRating,
    required this.screeningTime,
    required this.posterImagePath,
    required this.ticketPrice,
  });

  String get formattedPrice {
    return '£${ticketPrice.toStringAsFixed(2)}';
  }

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] as String,
      title: json['title'] as String,
      synopsis: json['synopsis'] as String,
      ageRating: json['ageRating'] as String,
      screeningTime: json['screeningTime'] as String,
      posterImagePath: json['posterImagePath'] as String,
      ticketPrice: (json['ticketPrice'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'synopsis': synopsis,
      'ageRating': ageRating,
      'screeningTime': screeningTime,
      'posterImagePath': posterImagePath,
      'ticketPrice': ticketPrice,
    };
  }
}
