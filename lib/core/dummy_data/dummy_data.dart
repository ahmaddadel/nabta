import 'package:nabta/core/resources/app_assets.dart';

class DummyData {
  static const List<Map<String, String>> categories = [
    {"name": "نباتات منزلية", "image": AppImages.categoryImg1},
    {"name": "نباتات الزينة", "image": AppImages.categoryImg2},
    {"name": "أشجار", "image": AppImages.categoryImg3},
    {"name": "صبار", "image": AppImages.categoryImg4},
    {"name": "بذور", "image": AppImages.categoryImg5},
  ];

  static const List<Map<String, dynamic>> products = [
    {
      "name": "نبتة الصبار",
      "description": "نبتة صبار جميلة وسهلة العناية",
      "image": AppImages.productImg,
      "price": 120.0,
      "rating": 4.7,
      "reviews": 35,
    },
    {
      "name": "نبتة اللافندر",
      "description": "نبتة عطرية جميلة للمنزل",
      "image": AppImages.productImg1,
      "price": 150.0,
      "rating": 4.8,
      "reviews": 42,
    },
    {
      "name": "نبتة الريحان",
      "description": "نبتة عطرية مناسبة للمطبخ",
      "image": AppImages.productImg2,
      "price": 80.0,
      "rating": 4.6,
      "reviews": 28,
    },
    {
      "name": "نبتة النعناع",
      "description": "نبتة منعشة وسهلة النمو",
      "image": AppImages.productImg3,
      "price": 70.0,
      "rating": 4.5,
      "reviews": 21,
    },
    {
      "name": "نبتة الورد",
      "description": "ورد طبيعي بألوان جميلة",
      "image": AppImages.productImg,
      "price": 200.0,
      "rating": 4.9,
      "reviews": 56,
    },
    {
      "name": "نبتة الياسمين",
      "description": "نبتة جميلة برائحة عطرية",
      "image": AppImages.productImg1,
      "price": 180.0,
      "rating": 4.8,
      "reviews": 47,
    },
    {
      "name": "نبتة الألوفيرا",
      "description": "نبتة طبيعية مفيدة وسهلة العناية",
      "image": AppImages.productImg2,
      "price": 130.0,
      "rating": 4.7,
      "reviews": 39,
    },
    {
      "name": "نبتة مونستيرا",
      "description": "نبتة منزلية بأوراق كبيرة وجميلة",
      "image": AppImages.productImg3,
      "price": 250.0,
      "rating": 4.9,
      "reviews": 63,
    },
  ];
}
