import 'package:ecomerce_app/features/shop/models/banner_model.dart';
import 'package:ecomerce_app/features/shop/models/category_model.dart';
import 'package:ecomerce_app/features/shop/models/product_attribute_model.dart';
import 'package:ecomerce_app/features/shop/models/product_model.dart';
import 'package:ecomerce_app/features/shop/models/product_variationModel.dart';
import 'package:ecomerce_app/routes/routes.dart';
import 'package:ecomerce_app/utils/constants/image_strings.dart';

import '../../../features/shop/models/barnd_model.dart';
import '../../../features/shop/models/brand_category.dart';
import '../../../features/shop/models/product_category_model.dart';

class TDummyData {
  // Brand-Category Relation
  static final List<BrandCategory> brandCategoryRelations = [
    BrandCategory(brandId: '1', categoryId: '1'), // Nike - Sports
    BrandCategory(brandId: '1', categoryId: '8'), // Nike - Sport Shoes
    BrandCategory(brandId: '2', categoryId: '1'), // Adidas - Sports
    BrandCategory(brandId: '2', categoryId: '10'), // Adidas - Track suits
    BrandCategory(brandId: '8', categoryId: '2'), // Kenwood - Electronics
    BrandCategory(brandId: '9', categoryId: '5'), // IKEA - Furniture
    BrandCategory(brandId: '5', categoryId: '2'), // Apple - Electronics
    BrandCategory(brandId: '10', categoryId: '2'), // Acer - Electronics
    BrandCategory(brandId: '3', categoryId: '1'), // Jordan - Sports
    BrandCategory(brandId: '3', categoryId: '8'), // Jordan - Sport Shoes
    BrandCategory(brandId: '4', categoryId: '1'), // Puma - Sports
    BrandCategory(brandId: '4', categoryId: '8'), // Puma - Sport Shoes
    BrandCategory(brandId: '6', categoryId: '3'), // Zara - Clothes
    BrandCategory(brandId: '7', categoryId: '2'), // Samsung - Electronics
  ];

// Category-Product Relation
  static final List<ProductCategoryModel> categoryProductRelations = [
    ProductCategoryModel(categoryId: '1', productId: '001'),
    ProductCategoryModel(categoryId: '1', productId: '006'),
    ProductCategoryModel(
        categoryId: '1', productId: '007'), // Sports - Green Nike Sport shoe
    ProductCategoryModel(categoryId: '10', productId: '002'),
    ProductCategoryModel(categoryId: '9', productId: '003'),
    ProductCategoryModel(
        categoryId: '2',
        productId: '003'), // Track suits - Blue T-shirts for all ages
    ProductCategoryModel(categoryId: '8', productId: '003'),
    ProductCategoryModel(
        categoryId: '8',
        productId: '007'), // Sport Shoes - Red Puma Training Shoe
    ProductCategoryModel(
        categoryId: '6', productId: '004'), // Shoes - White Reebok Walking Shoe
    ProductCategoryModel(
        categoryId: '5',
        productId: '005'), // Furniture - Yellow Asics Running Shoe
  ];

  /// -- Banners
  static final List<BannerModel> banners = [
    BannerModel(
        imageUrl: TImages.banner1,
        targetScreen: TRoutes.order,
        active: false,
        id: '1'),
    BannerModel(
        imageUrl: TImages.banner2,
        targetScreen: TRoutes.cart,
        active: true,
        id: '2'),
    BannerModel(
        imageUrl: TImages.banner3,
        targetScreen: TRoutes.favorites,
        active: true,
        id: '3'),
    BannerModel(
        imageUrl: TImages.banner4,
        targetScreen: TRoutes.search,
        active: true,
        id: '4'),
    BannerModel(
        imageUrl: TImages.banner5,
        targetScreen: TRoutes.settings,
        active: true,
        id: '5'),
    BannerModel(
        imageUrl: TImages.banner6,
        targetScreen: TRoutes.userAddress,
        active: true,
        id: '6'),
    BannerModel(
        imageUrl: TImages.banner7,
        targetScreen: TRoutes.checkout,
        active: false,
        id: '7'),
    BannerModel(
        imageUrl: TImages.banner8,
        targetScreen: TRoutes.order,
        active: true,
        id: '8'),
  ];

  /// -- User
  /// -- List of all Categories
  static final List<CategoryModel> categories = [
    CategoryModel(
        id: '1', name: 'Sports', image: TImages.sportIcon, isFeatured: true),
    CategoryModel(
        id: '5',
        name: 'Furniture',
        image: TImages.furnitureIcon,
        isFeatured: true),
    CategoryModel(
        id: '2',
        name: 'Electronics',
        image: TImages.electronicsIcon,
        isFeatured: true),
    CategoryModel(
        id: '3', name: 'Clothes', image: TImages.clothIcon, isFeatured: true),
    CategoryModel(
        id: '4', name: 'Animals', image: TImages.animalIcon, isFeatured: true),
    CategoryModel(
        id: '6', name: 'Shoes', image: TImages.shoeIcon, isFeatured: true),
    CategoryModel(
        id: '7',
        name: 'Cosmetics',
        image: TImages.cosmeticsIcon,
        isFeatured: true),
    CategoryModel(
        id: '14',
        name: 'Jewelery',
        image: TImages.jeweleryIcon,
        isFeatured: true),

    /// Sub Categories
    CategoryModel(
        id: '8',
        name: 'Sport Shoes',
        image: TImages.sportIcon,
        isFeatured: false,
        parentId: '1'),
    CategoryModel(
        id: '9',
        name: 'Track suits',
        image: TImages.sportIcon,
        isFeatured: false,
        parentId: '1'),
    CategoryModel(
        id: '10',
        name: 'Sports Equipments',
        image: TImages.sportIcon,
        isFeatured: false,
        parentId: '1'),

    // Furniture
    CategoryModel(
        id: '11',
        name: 'Bedroom Furniture',
        image: TImages.furnitureIcon,
        isFeatured: false,
        parentId: '5'),
    CategoryModel(
        id: '12',
        name: 'Kitchen Furniture',
        image: TImages.furnitureIcon,
        isFeatured: false,
        parentId: '5'),
    CategoryModel(
        id: '13',
        name: 'Office Furniture',
        image: TImages.furnitureIcon,
        isFeatured: false,
        parentId: '5'),
    //electrnices
    CategoryModel(
        id: '14',
        name: 'Laptop',
        image: TImages.electronicsIcon,
        isFeatured: false,
        parentId: '2'),
    CategoryModel(
        id: '15',
        name: 'Mobile',
        image: TImages.electronicsIcon,
        isFeatured: false,
        parentId: '2'),

    // cloths
    CategoryModel(
        id: '16',
        name: 'Shirts',
        image: TImages.clothIcon,
        isFeatured: false,
        parentId: '3'),
  ];

  /// Brands
  static final List<BrandModel> brands = [
    BrandModel(
        id: '1',
        name: 'Nike',
        image: TImages.nikeLogo,
        productsCount: 256,
        isFeatured: true),
    BrandModel(
        id: '2',
        name: 'Adidas',
        image: TImages.adidasLogo,
        productsCount: 95,
        isFeatured: true),
    BrandModel(
        id: '8',
        name: 'Kenwood',
        image: TImages.kenwoodLogo,
        productsCount: 36,
        isFeatured: false),
    BrandModel(
        id: '9',
        name: 'IKEA',
        image: TImages.ikeaLogo,
        productsCount: 36,
        isFeatured: false),
    BrandModel(
        id: '5',
        name: 'Apple',
        image: TImages.appleLogo,
        productsCount: 16,
        isFeatured: true),
    BrandModel(
        id: '10',
        name: 'Acer',
        image: TImages.acerlogo,
        productsCount: 36,
        isFeatured: false),
    BrandModel(
        id: '3',
        name: 'Jordan',
        image: TImages.jordanLogo,
        productsCount: 36,
        isFeatured: true),
    BrandModel(
        id: '4',
        name: 'Puma',
        image: TImages.pumaLogo,
        productsCount: 65,
        isFeatured: true),
    BrandModel(
        id: '6',
        name: 'Zara',
        image: TImages.zaraLogo,
        productsCount: 36,
        isFeatured: true),
    BrandModel(
        id: '7',
        name: 'Samsung',
        image: TImages.electronicsIcon,
        productsCount: 36,
        isFeatured: false),
  ];

  /// -- List of all brand categories

  /// -- Products
  static final List<ProductModel> products = [
    ProductModel(
      id: '001',
      title: 'Green Nike Sport shoe',
      stock: 15,
      price: 135,
      isFeatured: true,
      thumbnail: TImages.productImage1,
      discription: 'Green Nike Sport shoe',
      brand: BrandModel(
          id: '1',
          name: 'Nike',
          image: TImages.nikeLogo,
          productsCount: 256,
          isFeatured: true),
      images: [
        TImages.productImage1,
        TImages.productImage23,
        TImages.productImage21,
        TImages.productImage9
      ],
      salePrice: 30,
      sku: 'ABR4568',
      categoryId: '1',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['Green', 'Black', 'Red']),
        ProductAttributeModel(
            name: 'Size', values: ['EU 30', 'EU 32', 'EU 34']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '2',
            stock: 15,
            price: 132,
            image: TImages.productImage23,
            attributeValue: {'Color': 'Black', 'Size': 'EU 32'}),
        ProductVariationModel(
            id: '3',
            stock: 0,
            price: 132,
            image: TImages.productImage23,
            attributeValue: {'Color': 'Black', 'Size': 'EU 34'}),
        ProductVariationModel(
            id: '4',
            stock: 222,
            price: 132,
            image: TImages.productImage1,
            attributeValue: {'Color': 'Green', 'Size': 'EU 32'}),
        ProductVariationModel(
            id: '5',
            stock: 0,
            price: 132,
            image: TImages.productImage21,
            attributeValue: {'Color': 'Red', 'Size': 'EU 34'}),
        ProductVariationModel(
            id: '6',
            stock: 11,
            price: 132,
            image: TImages.productImage21,
            attributeValue: {'Color': 'Red', 'Size': 'EU 32'}),
      ],
      productType: 'ProductType.variable',
    ),
    ProductModel(
      id: '002',
      title: 'Blue T-shirts for all ages',
      stock: 15,
      price: 35,
      isFeatured: true,
      thumbnail: TImages.productImage69,
      discription: 'Blue Adidas Running Shoe',
      brand: BrandModel(
        id: '6',
        name: 'Zara',
        image: TImages.zaraLogo,
      ),
      images: [
        TImages.productImage68,
        TImages.productImage69,
        TImages.productImage5,
      ],
      salePrice: 30,
      sku: 'BGR7890',
      categoryId: '10',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['Blue', 'White', 'Gray']),
        ProductAttributeModel(
            name: 'Size', values: ['EU 40', 'EU 42', 'EU 44']),
      ],
      productType: 'ProductType.single',
    ),
    ProductModel(
      id: '003',
      title: 'Red Puma Training Shoe',
      stock: 10,
      price: 110,
      isFeatured: true,
      thumbnail: TImages.productImage3,
      discription: 'Red Puma Training Shoe',
      brand: BrandModel(
          id: '4',
          name: 'Puma',
          image: TImages.pumaLogo,
          productsCount: 180,
          isFeatured: true),
      images: [
        TImages.productImage3,
        TImages.productImage25,
        TImages.productImage23,
        TImages.productImage11
      ],
      salePrice: 20,
      sku: 'CPR1234',
      categoryId: '8',
      productAttributes: [
        ProductAttributeModel(
            name: 'Color', values: ['Red', 'Black', 'Yellow']),
        ProductAttributeModel(
            name: 'Size', values: ['EU 38', 'EU 40', 'EU 42']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '12',
            stock: 15,
            price: 105,
            image: TImages.productImage25,
            attributeValue: {'Color': 'Red', 'Size': 'EU 40'}),
        ProductVariationModel(
            id: '13',
            stock: 0,
            price: 105,
            image: TImages.productImage25,
            attributeValue: {'Color': 'Black', 'Size': 'EU 42'}),
        ProductVariationModel(
            id: '14',
            stock: 20,
            price: 105,
            image: TImages.productImage3,
            attributeValue: {'Color': 'Yellow', 'Size': 'EU 40'}),
        ProductVariationModel(
            id: '15',
            stock: 2,
            price: 105,
            image: TImages.productImage23,
            attributeValue: {'Color': 'Red', 'Size': 'EU 38'}),
        ProductVariationModel(
            id: '16',
            stock: 6,
            price: 105,
            image: TImages.productImage23,
            attributeValue: {'Color': 'Black', 'Size': 'EU 40'}),
      ],
      productType: 'ProductType.variable',
    ),
    ProductModel(
      id: '004',
      title: 'White Reebok Walking Shoe',
      stock: 25,
      price: 100,
      isFeatured: false,
      thumbnail: TImages.productImage4,
      discription: 'White Reebok Walking Shoe',
      brand: BrandModel(
          id: '1',
          name: 'Nike',
          image: TImages.productImage25,
          productsCount: 200,
          isFeatured: false),
      images: [
        TImages.productImage4,
        TImages.productImage26,
        TImages.productImage24,
        TImages.productImage12
      ],
      salePrice: 18,
      sku: 'DRR5678',
      categoryId: '6',
      productAttributes: [
        ProductAttributeModel(
            name: 'Color', values: ['White', 'Gray', 'Black']),
        ProductAttributeModel(
            name: 'Size', values: ['EU 36', 'EU 38', 'EU 40']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '17',
            stock: 12,
            price: 98,
            image: TImages.productImage26,
            attributeValue: {'Color': 'White', 'Size': 'EU 38'}),
        ProductVariationModel(
            id: '18',
            stock: 0,
            price: 98,
            image: TImages.productImage26,
            attributeValue: {'Color': 'Gray', 'Size': 'EU 40'}),
        ProductVariationModel(
            id: '19',
            stock: 30,
            price: 98,
            image: TImages.productImage4,
            attributeValue: {'Color': 'Black', 'Size': 'EU 38'}),
        ProductVariationModel(
            id: '20',
            stock: 4,
            price: 98,
            image: TImages.productImage24,
            attributeValue: {'Color': 'White', 'Size': 'EU 36'}),
        ProductVariationModel(
            id: '21',
            stock: 8,
            price: 98,
            image: TImages.productImage24,
            attributeValue: {'Color': 'Gray', 'Size': 'EU 38'}),
      ],
      productType: 'ProductType.variable',
    ),
    ProductModel(
      id: '005',
      title: 'Yellow Asics Running Shoe',
      stock: 18,
      price: 140,
      isFeatured: true,
      thumbnail: TImages.productImage5,
      discription: 'Yellow Asics Running Shoe',
      brand: BrandModel(
          id: '5',
          name: 'Asics',
          image: TImages.productImage25,
          productsCount: 150,
          isFeatured: true),
      images: [
        TImages.productImage5,
        TImages.productImage27,
        TImages.productImage25,
        TImages.productImage13
      ],
      salePrice: 35,
      sku: 'FGR8901',
      categoryId: '5',
      productAttributes: [
        ProductAttributeModel(
            name: 'Color', values: ['Yellow', 'Blue', 'Green']),
        ProductAttributeModel(
            name: 'Size', values: ['EU 42', 'EU 44', 'EU 46']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '22',
            stock: 7,
            price: 138,
            image: TImages.productImage27,
            attributeValue: {'Color': 'Yellow', 'Size': 'EU 44'}),
        ProductVariationModel(
            id: '23',
            stock: 0,
            price: 138,
            image: TImages.productImage27,
            attributeValue: {'Color': 'Blue', 'Size': 'EU 46'}),
        ProductVariationModel(
            id: '24',
            stock: 20,
            price: 138,
            image: TImages.productImage5,
            attributeValue: {'Color': 'Green', 'Size': 'EU 44'}),
        ProductVariationModel(
            id: '25',
            stock: 3,
            price: 138,
            image: TImages.productImage25,
            attributeValue: {'Color': 'Yellow', 'Size': 'EU 42'}),
        ProductVariationModel(
            id: '26',
            stock: 9,
            price: 138,
            image: TImages.productImage25,
            attributeValue: {'Color': 'Blue', 'Size': 'EU 44'}),
      ],
      productType: 'ProductType.variable',
    ),
    ProductModel(
      id: '006',
      title: 'Black Under Armour Training Shoe',
      stock: 12,
      price: 130,
      isFeatured: false,
      thumbnail: TImages.productImage6,
      discription: 'Black Under Armour Training Shoe',
      brand: BrandModel(
          id: '6',
          name: 'Under Armour',
          image: TImages.productImage25,
          productsCount: 220,
          isFeatured: false),
      images: [
        TImages.productImage6,
        TImages.productImage28,
        TImages.productImage26,
        TImages.productImage14
      ],
      salePrice: 28,
      sku: 'HGR3456',
      categoryId: '6',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['Black', 'Red', 'Blue']),
        ProductAttributeModel(
            name: 'Size', values: ['EU 40', 'EU 42', 'EU 44']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '27',
            stock: 8,
            price: 127,
            image: TImages.productImage28,
            attributeValue: {'Color': 'Black', 'Size': 'EU 42'}),
        ProductVariationModel(
            id: '28',
            stock: 0,
            price: 127,
            image: TImages.productImage28,
            attributeValue: {'Color': 'Red', 'Size': 'EU 44'}),
        ProductVariationModel(
            id: '29',
            stock: 22,
            price: 127,
            image: TImages.productImage6,
            attributeValue: {'Color': 'Blue', 'Size': 'EU 42'}),
        ProductVariationModel(
            id: '30',
            stock: 2,
            price: 127,
            image: TImages.productImage26,
            attributeValue: {'Color': 'Black', 'Size': 'EU 40'}),
        ProductVariationModel(
            id: '31',
            stock: 5,
            price: 127,
            image: TImages.productImage26,
            attributeValue: {'Color': 'Red', 'Size': 'EU 42'}),
      ],
      productType: 'ProductType.variable',
    ),
    ProductModel(
      id: '007',
      title: 'Gray New Balance Casual Shoe',
      stock: 22,
      price: 90,
      isFeatured: true,
      thumbnail: TImages.productImage7,
      discription: 'Gray New Balance Casual Shoe',
      brand: BrandModel(
          id: '7',
          name: 'New Balance',
          image: TImages.productImage25,
          productsCount: 190,
          isFeatured: true),
      images: [
        TImages.productImage7,
        TImages.productImage29,
        TImages.productImage27,
        TImages.productImage15
      ],
      salePrice: 22,
      sku: 'JKL6789',
      categoryId: '7',
      productAttributes: [
        ProductAttributeModel(
            name: 'Color', values: ['Gray', 'White', 'Black']),
        ProductAttributeModel(
            name: 'Size', values: ['EU 44', 'EU 46', 'EU 48']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '32',
            stock: 9,
            price: 88,
            image: TImages.productImage29,
            attributeValue: {'Color': 'Gray', 'Size': 'EU 46'}),
        ProductVariationModel(
            id: '33',
            stock: 0,
            price: 88,
            image: TImages.productImage29,
            attributeValue: {'Color': 'White', 'Size': 'EU 48'}),
        ProductVariationModel(
            id: '34',
            stock: 25,
            price: 88,
            image: TImages.productImage7,
            attributeValue: {'Color': 'Black', 'Size': 'EU 46'}),
        ProductVariationModel(
            id: '35',
            stock: 4,
            price: 88,
            image: TImages.productImage27,
            attributeValue: {'Color': 'Gray', 'Size': 'EU 44'}),
        ProductVariationModel(
            id: '36',
            stock: 7,
            price: 88,
            image: TImages.productImage27,
            attributeValue: {'Color': 'White', 'Size': 'EU 46'}),
      ],
      productType: 'ProductType.variable',
    ),
    ProductModel(
      id: '008',
      title: 'Pink Skechers Walking Shoe',
      stock: 30,
      price: 80,
      isFeatured: false,
      thumbnail: TImages.productImage8,
      discription: 'Pink Skechers Walking Shoe',
      brand: BrandModel(
          id: '8',
          name: 'Skechers',
          image: TImages.productImage25,
          productsCount: 160,
          isFeatured: false),
      images: [
        TImages.productImage8,
        TImages.productImage30,
        TImages.productImage28,
        TImages.productImage16
      ],
      salePrice: 15,
      sku: 'LMN2345',
      categoryId: '8',
      productAttributes: [
        ProductAttributeModel(
            name: 'Color', values: ['Pink', 'Purple', 'Black']),
        ProductAttributeModel(
            name: 'Size', values: ['EU 36', 'EU 38', 'EU 40']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '37',
            stock: 12,
            price: 78,
            image: TImages.productImage30,
            attributeValue: {'Color': 'Pink', 'Size': 'EU 38'}),
        ProductVariationModel(
            id: '38',
            stock: 0,
            price: 78,
            image: TImages.productImage30,
            attributeValue: {'Color': 'Purple', 'Size': 'EU 40'}),
        ProductVariationModel(
            id: '39',
            stock: 28,
            price: 78,
            image: TImages.productImage8,
            attributeValue: {'Color': 'Black', 'Size': 'EU 38'}),
        ProductVariationModel(
            id: '40',
            stock: 3,
            price: 78,
            image: TImages.productImage28,
            attributeValue: {'Color': 'Pink', 'Size': 'EU 36'}),
        ProductVariationModel(
            id: '41',
            stock: 7,
            price: 78,
            image: TImages.productImage28,
            attributeValue: {'Color': 'Purple', 'Size': 'EU 38'}),
      ],
      productType: 'ProductType.variable',
    ),
    ProductModel(
      id: '009',
      title: 'Orange Vans Skating Shoe',
      stock: 17,
      price: 75,
      isFeatured: true,
      thumbnail: TImages.productImage9,
      discription: 'Orange Vans Skating Shoe',
      brand: BrandModel(
          id: '9',
          name: 'Vans',
          image: TImages.productImage25,
          productsCount: 140,
          isFeatured: true),
      images: [
        TImages.productImage9,
        TImages.productImage31,
        TImages.productImage29,
        TImages.productImage17
      ],
      salePrice: 20,
      sku: 'NOP5678',
      categoryId: '9',
      productAttributes: [
        ProductAttributeModel(
            name: 'Color', values: ['Orange', 'White', 'Black']),
        ProductAttributeModel(
            name: 'Size', values: ['EU 38', 'EU 40', 'EU 42']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '42',
            stock: 5,
            price: 73,
            image: TImages.productImage31,
            attributeValue: {'Color': 'Orange', 'Size': 'EU 40'}),
        ProductVariationModel(
            id: '43',
            stock: 0,
            price: 73,
            image: TImages.productImage31,
            attributeValue: {'Color': 'White', 'Size': 'EU 42'}),
        ProductVariationModel(
            id: '44',
            stock: 22,
            price: 73,
            image: TImages.productImage9,
            attributeValue: {'Color': 'Black', 'Size': 'EU 40'}),
        ProductVariationModel(
            id: '45',
            stock: 2,
            price: 73,
            image: TImages.productImage29,
            attributeValue: {'Color': 'Orange', 'Size': 'EU 38'}),
        ProductVariationModel(
            id: '46',
            stock: 4,
            price: 73,
            image: TImages.productImage29,
            attributeValue: {'Color': 'White', 'Size': 'EU 40'}),
      ],
      productType: 'ProductType.variable',
    ),
    ProductModel(
      id: '010',
      title: 'Purple Converse All-Star Shoe',
      stock: 24,
      price: 85,
      isFeatured: false,
      thumbnail: TImages.productImage10,
      discription: 'Purple Converse All-Star Shoe',
      brand: BrandModel(
          id: '10',
          name: 'Converse',
          image: TImages.productImage25,
          productsCount: 170,
          isFeatured: false),
      images: [
        TImages.productImage10,
        TImages.productImage32,
        TImages.productImage30,
        TImages.productImage18
      ],
      salePrice: 19,
      sku: 'QRS6789',
      categoryId: '10',
      productAttributes: [
        ProductAttributeModel(
            name: 'Color', values: ['Purple', 'White', 'Black']),
        ProductAttributeModel(
            name: 'Size', values: ['EU 40', 'EU 42', 'EU 44']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '47',
            stock: 11,
            price: 83,
            image: TImages.productImage32,
            attributeValue: {'Color': 'Purple', 'Size': 'EU 42'}),
        ProductVariationModel(
            id: '48',
            stock: 0,
            price: 83,
            image: TImages.productImage32,
            attributeValue: {'Color': 'White', 'Size': 'EU 44'}),
        ProductVariationModel(
            id: '49',
            stock: 30,
            price: 83,
            image: TImages.productImage10,
            attributeValue: {'Color': 'Black', 'Size': 'EU 42'}),
        ProductVariationModel(
            id: '50',
            stock: 6,
            price: 83,
            image: TImages.productImage30,
            attributeValue: {'Color': 'Purple', 'Size': 'EU 40'}),
        ProductVariationModel(
            id: '51',
            stock: 8,
            price: 83,
            image: TImages.productImage30,
            attributeValue: {'Color': 'White', 'Size': 'EU 42'}),
      ],
      productType: 'ProductType.variable',
    ),
  ];
}
