import 'package:get/get.dart';

import '../model/category.dart';
import '../model/product.dart';

class ProductData {
  static final List<Product> productData = [
    Product(
      id: 1,
      productName: "Wirless Headphones",
      price: 129,
      rating: 4.8,
      imageUrl: [
        "https://assets.kmart.com.au/transform/19a154b9-2e55-4b89-8797-06686f6196df/43646722-1?io=transform:fit,width:3840,height:4800&quality=90",
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAMLwcSH1ivTNzC3Pq-QX3ei_MChAu5VfwNd3q4IouAA&s",
        "https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcQ4Tpc08BKG8jHU7h0AKtj80fK6mooxf-7G-Uae-bIJpdnyW2r8",
      ],
      discount: null,
      sizes: null,
      category: Category(categoryName: "Fashion"),
      description: 'fdsajlkfsdalj fsdajlkdsafljsafd lkjfda fdajlkdsfalkf',
    ),
    Product(
      id: 2,
      productName: "smart_watch".tr,
      price: 199,
      rating: 4.8,
      imageUrl: [
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQDLabv_cacZ7MtO3ZykvyEEjCO3e2V4NSCMeTqeCit1ajNvgsHGuljU3Y&s=10",
        "https://www.giztop.com/media/catalog/product/cache/1164a4229eac0fb51d00c56f5af92b77/x/i/xiaomi_huami_amazfit_smartwatch.jpg",
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnj-S0FuhpSlwTwBUs1dQ8VDNdyOuJNzvvYF84hfG7HSdOyx41",
      ],
      discount: null,
      sizes: null,
      category: Category(categoryName: "Electronic"),
      description: '',

    ),
    Product(
      id: 3,
      productName: "Nike Air Max 270",
      price: 129,
      rating: 4.8,
      imageUrl: [
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSU737UotgPxl0LmQgfrJlAiEOrsDewxo0EnEqJECgB-zRtb35J",
        "https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcTR4Qvzugacw379IGRBlfibJ688OoXiXSqiOnmmHknYD8Q7dWVo",
        "https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcQw3FHpR1hrbyjIynJrDkyrVOjYi3nN15DjD-tBsq6nN6dY5nKZ",
      ],
      discount: 20,
      sizes: [6, 7, 8, 9, 10],
      category: Category(categoryName: "Beauty"),
      description: '',
    ),
    Product(
      id: 4,
      productName: "Wirless Headphones",
      price: 129,
      rating: 4.8,
      imageUrl: [
        "https://assets.kmart.com.au/transform/19a154b9-2e55-4b89-8797-06686f6196df/43646722-1?io=transform:fit,width:3840,height:4800&quality=90",
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAMLwcSH1ivTNzC3Pq-QX3ei_MChAu5VfwNd3q4IouAA&s",
        "https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcQ4Tpc08BKG8jHU7h0AKtj80fK6mooxf-7G-Uae-bIJpdnyW2r8",
      ],
      discount: null,
      sizes: null,
      category: Category(categoryName: "Home&Living"),
      description: '',
    ),
    Product(
      id: 5,
      productName: "Wirless Headphones",
      price: 199,
      rating: 4.8,
      imageUrl: [
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQDLabv_cacZ7MtO3ZykvyEEjCO3e2V4NSCMeTqeCit1ajNvgsHGuljU3Y&s=10",
        "https://www.giztop.com/media/catalog/product/cache/1164a4229eac0fb51d00c56f5af92b77/x/i/xiaomi_huami_amazfit_smartwatch.jpg",
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnj-S0FuhpSlwTwBUs1dQ8VDNdyOuJNzvvYF84hfG7HSdOyx41",
      ],
      discount: null,
      sizes: null,
      category: Category(categoryName: "Fashion"),
      description: '',
    ),
    Product(
      id: 6,
      productName: "Nike Air Max 270",
      price: 129,
      rating: 4.8,
      imageUrl: [
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSU737UotgPxl0LmQgfrJlAiEOrsDewxo0EnEqJECgB-zRtb35J",
        "https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcTR4Qvzugacw379IGRBlfibJ688OoXiXSqiOnmmHknYD8Q7dWVo",
        "https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcQw3FHpR1hrbyjIynJrDkyrVOjYi3nN15DjD-tBsq6nN6dY5nKZ",
      ],
      discount: 20,
      sizes: [6, 7, 8, 9, 10],
      category: Category(categoryName: "Home&Living"),
      description: 'dfsajjhjkdkdsdjasdlohifeeasd f ajfsajksfadjfas  df',
    ),
  ];
}
