class SuraModel {
  int suraNumber;
  String suraNameArabic;
  String suraNameEnglish;
  int verses;

  SuraModel({
    required this.suraNumber,
    required this.suraNameArabic,
    required this.suraNameEnglish,
    required this.verses,
  });
  static List<SuraModel> suraList=[
    SuraModel(suraNumber: 1, suraNameArabic: "الفاتحة", suraNameEnglish: "Al-Fatihah", verses: 7),
    SuraModel(suraNumber: 2, suraNameArabic: "البقرة", suraNameEnglish: "Al-Baqarah", verses: 286),
    SuraModel(suraNumber: 3, suraNameArabic: "آل عمران", suraNameEnglish: "Aal-Imran", verses: 200),
    SuraModel(suraNumber: 4, suraNameArabic: "النساء", suraNameEnglish: "An-Nisa", verses: 176),
    SuraModel(suraNumber: 5, suraNameArabic: "المائدة", suraNameEnglish: "Al-Ma'idah", verses: 120),
    SuraModel(suraNumber: 6, suraNameArabic: "الأنعام", suraNameEnglish: "Al-An'am", verses: 165),
    SuraModel(suraNumber: 7, suraNameArabic: "الأعراف", suraNameEnglish: "Al-A'raf", verses: 206),
    SuraModel(suraNumber: 8, suraNameArabic: "الأنفال", suraNameEnglish: "Al-Anfal", verses: 75),
    SuraModel(suraNumber: 9, suraNameArabic: "التوبة", suraNameEnglish: "At-Tawbah", verses: 129),

     ];
}
