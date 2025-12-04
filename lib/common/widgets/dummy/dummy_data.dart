

import '../../../features/authentication/models/user_model/user_model.dart';
import '../../../features/personalization/models/address_model.dart';
import '../../../features/shop/models/barnd_model.dart';
import '../../../features/shop/models/category_model.dart';
import '../../../features/shop/models/product_attribute_model.dart';
import '../../../features/shop/models/product_model.dart';
import '../../../features/shop/models/product_variationModel.dart';
import '../../../utils/constants/image_strings.dart';

class TDummyData {

  /// -- User
  // static final UserModel user = UserModel(
  //   fu: 'Coding with T',
  //   email: 'support@codingwithT.com',
  //   phoneNumber: '+14155552671',
  //   profilePicture: TImages.user,
  //   addresses: [
  //     AddressModel(
  //       id: '1',
  //       name: 'Coding with T',
  //       phoneNumber: '+923178059528',
  //       street: '82356 Timmy Coves',
  //       city: 'South Liana',
  //       state: 'Maine',
  //       postalCode: '87665',
  //       country: 'USA',
  //     ),
  //     AddressModel(
  //       id: '6',
  //       name: 'John Doe',
  //       phoneNumber: '+1234567890',
  //       street: '123 Main Street',
  //       city: 'New York',
  //       state: 'New York',
  //       postalCode: '10001',
  //       country: 'United States',
  //     ),
  //
  //     AddressModel(
  //       id: '2',
  //       name: 'Alice Smith',
  //       phoneNumber: '+9876543210',
  //       street: '456 Elm Avenue',
  //       city: 'Los Angeles',
  //       state: 'California',
  //       postalCode: '90001',
  //       country: 'United States',
  //     ),
  //
  //     AddressModel(
  //       id: '3',
  //       name: 'Taimoor Sikander',
  //       phoneNumber: '+923178059528',
  //       street: 'Street 35',
  //       city: 'Islamabad',
  //       state: 'Federal',
  //       postalCode: '48000',
  //       country: 'Pakistan',
  //     ),
  //
  //     AddressModel(
  //       id: '4',
  //       name: 'Maria Garcia',
  //       phoneNumber: '+5412345678',
  //       street: '789 Oak Road',
  //       city: 'Buenos Aires',
  //       state: 'Buenos Aires',
  //       postalCode: '1001',
  //       country: 'Argentina',
  //     ),
  //
  //     AddressModel(
  //       id: '5',
  //       name: 'Liam Johnson',
  //       phoneNumber: '+447890123456',
  //       street: '10 Park Lane',
  //       city: 'London',
  //       state: 'England',
  //       postalCode: 'SW1A 1AA',
  //       country: 'United Kingdom',
  //     )
  //   ],
  //   id: '',
  //   isEmailVerified: true, isProfileActive: true,
  // );

  /// -- Cart
  // static final CartModel cart = CartModel(
  //   cartId: '001',
  //   items: [
  //     CartItemModel(
  //       productId: '001',
  //       variationId: '1',
  //       quantity: 1,
  //       title: products[0].title,
  //       image: products[0].thumbnail,
  //       brandName: products[0].brand!.name,
  //       price: products[0].productVariations![0].price,
  //       selectedVariation: products[0].productVariations![0].attributeValues,
  //     ),
  //     CartItemModel(
  //       productId: '002',
  //       variationId: '',
  //       quantity: 1,
  //       title: products[1].title,
  //       image: products[1].thumbnail,
  //       brandName: products[1].brand!.name,
  //       price: products[1].price,
  //       selectedVariation: products[1].productVariations != null ? products[1].productVariations![1].attributeValues : {},
  //     ),
  //   ],
  // );

  /// -- List of all Categories
  static final List<CategoryModel> categories = [
    CategoryModel(id: '1', image: TImages.sportIcon, name: 'Sports', isFeatured: true),
    CategoryModel(id: '5', image: TImages.furnitureIcon, name: 'Furniture', isFeatured: true),
    CategoryModel(id: '2', image: TImages.electronicsIcon, name: 'Electronics', isFeatured: true),
    CategoryModel(id: '3', image: TImages.clothIcon, name: 'Clothes', isFeatured: true),
    CategoryModel(id: '4', image: TImages.animalIcon, name: 'Animals', isFeatured: true),
    CategoryModel(id: '6', image: TImages.shoeIcon, name: 'Shoes', isFeatured: true),
    CategoryModel(id: '7', image: TImages.cosmeticsIcon, name: 'Cosmetics', isFeatured: true),
    CategoryModel(id: '14', image: TImages.jeweleryIcon, name: 'Jewelery', isFeatured: true),

    ///subcategories
    CategoryModel(id: '8',
        image: TImages.sportIcon,
        name: 'Sport Shoes',
        parentId: '1',
        isFeatured: false),
    CategoryModel(id: '9',
        image: TImages.sportIcon,
        name: 'Track suits',
        parentId: '1',
        isFeatured: false),
    CategoryModel(id: '10',
        image: TImages.sportIcon,
        name: 'Sports Equipments',
        parentId: '1',
        isFeatured: false),
    //furniture
    CategoryModel(id: '11',
        image: TImages.furnitureIcon,
        name: 'Bedroom furniture',
        parentId: '5',
        isFeatured: false),
    CategoryModel(id: '12',
        image: TImages.furnitureIcon,
        name: 'Kitchen furniture',
        parentId: '5',
        isFeatured: false),
    CategoryModel(id: '13',
        image: TImages.furnitureIcon,
        name: 'Office furniture',
        parentId: '5',
        isFeatured: false),
    //electronics
    CategoryModel(id: '14',
        image: TImages.electronicsIcon,
        name: 'Laptop',
        parentId: '2',
        isFeatured: false),
    CategoryModel(id: '15',
        image: TImages.electronicsIcon,
        name: 'Mobile',
        parentId: '2',
        isFeatured: false),

    CategoryModel(id: '16',
        image: TImages.clothIcon,
        name: 'Shirts',
        parentId: '3',
        isFeatured: false),
  ];

  /// -- List of all Products
  // static final List<ProductModel> products = [
  //   ProductModel(
  //     id: '001',
  //     title: 'Green Nike sports shoe',
  //     stock: 15,
  //     price: 135,
  //     isFeatured: true,
  //     thumbnail: TImages.productImage1,
  //     discription: 'Green Nike sports shoe',
  //     brand: BrandModel(id: '1',
  //         image: TImages.nikeLogo,
  //         name: 'Nike',
  //         productsCount: 265,
  //         isFeatured: true),
  //     images: [TImages.productImage1, TImages.productImage23, TImages.productImage21, TImages.productImage9],
  //     salePrice: 30,
  //     sku: 'ABR4568',
  //     categoryId: '1',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Color', values: ['Green', 'Black', 'Red']),
  //       ProductAttributeModel(name: 'Size', values: ['EU 30', 'EU 32', 'EU 34']),
  //     ],
  //     productVariations: [
  //       ProductVariationModel(
  //           id: '1',
  //           stock: 34,
  //           price: 134,
  //           salePrice: 122.6,
  //           image: TImages.productImage1,
  //           description: 'This is a Product description for Green Nike sports shoe.',
  //           attributeValue: {'Color': 'Green', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '2',
  //           stock: 15,
  //           price: 132,
  //           image: TImages.productImage23,
  //           attributeValue: {'Color': 'Black', 'Size': 'EU 32'}),
  //       ProductVariationModel(
  //           id: '3',
  //           stock: 0,
  //           price: 234,
  //           image: TImages.productImage23,
  //           attributeValue: {'Color': 'Black', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '4',
  //           stock: 222,
  //           price: 232,
  //           image: TImages.productImage1,
  //           attributeValue: {'Color': 'Green', 'Size': 'EU 32'}),
  //       ProductVariationModel(
  //           id: '5',
  //           stock: 0,
  //           price: 334,
  //           image: TImages.productImage21,
  //           attributeValue: {'Color': 'Red', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '6',
  //           stock: 11,
  //           price: 332,
  //           image: TImages.productImage21,
  //           attributeValue: {'Color': 'Red', 'Size': 'EU 32'}),
  //     ],
  //     productType: 'ProductType.variable',
  //   ),
  //   ProductModel(
  //     id: '002',
  //     title: 'Blue T-shirt for all ages',
  //     stock: 15,
  //     price: 35,
  //     isFeatured: true,
  //     thumbnail: TImages.productImage69,
  //     discription:
  //     'This is a Product description for Blue Nike Sleeve less vest. There are more things that can be added but i am just practicing and nothing else.',
  //     brand: BrandModel(id: '6', image: TImages.zaraLogo, name: 'ZARA'),
  //     images: [TImages.productImage68, TImages.productImage69, TImages.productImage5],
  //     salePrice: 30,
  //     sku: 'ABR4568',
  //     categoryId: '16',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Size', values: ['EU34', 'EU32']),
  //       ProductAttributeModel(name: 'Color', values: ['Green', 'Red', 'Blue']),
  //     ],
  //     productType: 'ProductType.single',
  //   ),
  //   ProductModel(
  //     id: '003',
  //     title: 'Leather brown Jacket',
  //     stock: 15,
  //     price: 38000,
  //     isFeatured: false,
  //     thumbnail: TImages.productImage64,
  //     discription:
  //     'This is a Product description for Leather brown Jacket. There are more things that can be added but i am just practicing and nothing else.',
  //     brand: BrandModel(id: '6', image: TImages.zaraLogo, name: 'ZARA'),
  //     images: [TImages.productImage64, TImages.productImage65, TImages.productImage66, TImages.productImage67],
  //     salePrice: 30,
  //     sku: 'ABR4568',
  //     categoryId: '16',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Size', values: ['EU34', 'EU32']),
  //       ProductAttributeModel(name: 'Color', values: ['Green', 'Red', 'Blue']),
  //     ],
  //     productType: 'ProductType.single',
  //   ),
  //   ProductModel(
  //     id: '004',
  //     title: '4 Color collar t-shirt dry fit',
  //     stock: 15,
  //     price: 135,
  //     isFeatured: false,
  //     thumbnail: TImages.productImage60,
  //     discription:
  //     'This is a Product description for 4 Color collar t-shirt dry fit. There are more things that can be added but its just a demo and nothing else.',
  //     brand: BrandModel(id: '6', image: TImages.zaraLogo, name: 'ZARA'),
  //     images: [TImages.productImage60, TImages.productImage61, TImages.productImage62, TImages.productImage63],
  //     salePrice: 30,
  //     sku: 'ABR4568',
  //     categoryId: '16',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Color', values: ['Red', 'Yellow', 'Green', 'Blue']),
  //       ProductAttributeModel(name: 'Size', values: ['EU 30', 'EU 32', 'EU 34']),
  //     ],
  //     productVariations: [
  //       ProductVariationModel(
  //           id: '1',
  //           stock: 34,
  //           price: 134,
  //           salePrice: 122.6,
  //           image: TImages.productImage60,
  //           description: 'This is a Product description for 4 Color collar t-shirt dry fit',
  //           attributeValue: {'Color': 'Red', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '2',
  //           stock: 15,
  //           price: 132,
  //           image: TImages.productImage60,
  //           attributeValue: {'Color': 'Red', 'Size': 'EU 32'}),
  //       ProductVariationModel(
  //           id: '3',
  //           stock: 0,
  //           price: 234,
  //           image: TImages.productImage61,
  //           attributeValue: {'Color': 'Yellow', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '4',
  //           stock: 222,
  //           price: 232,
  //           image: TImages.productImage61,
  //           attributeValue: {'Color': 'Yellow', 'Size': 'EU 32'}),
  //       ProductVariationModel(
  //           id: '5',
  //           stock: 0,
  //           price: 334,
  //           image: TImages.productImage62,
  //           attributeValue: {'Color': 'Green', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '6',
  //           stock: 11,
  //           price: 332,
  //           image: TImages.productImage62,
  //           attributeValue: {'Color': 'Green', 'Size': 'EU 30'}),
  //       ProductVariationModel(
  //           id: '7',
  //           stock: 0,
  //           price: 334,
  //           image: TImages.productImage63,
  //           attributeValue: {'Color': 'Blue', 'Size': 'EU 30'}),
  //       ProductVariationModel(
  //           id: '8',
  //           stock: 11,
  //           price: 332,
  //           image: TImages.productImage63,
  //           attributeValue: {'Color': 'Blue', 'Size': 'EU 34'}),
  //     ],
  //     productType: 'ProductType.variable',
  //   ),
  //
  //   ///Products after banner
  //   ProductModel(
  //     id: '005',
  //     title: 'Nike Air Jordon Shoes',
  //     stock: 15,
  //     price: 35,
  //     isFeatured: false,
  //     thumbnail: TImages.productImage10,
  //     discription: 'Nike Air Jordon Shoes for running. Quality product, Long Lasting',
  //     brand: BrandModel(id: '1',
  //         image: TImages.nikeLogo,
  //         name: 'Nike',
  //         productsCount: 265,
  //         isFeatured: true),
  //     images: [TImages.productImage7, TImages.productImage8, TImages.productImage9, TImages.productImage10],
  //     salePrice: 30,
  //     sku: 'ABR4568',
  //     categoryId: '8',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Color', values: ['Orange', 'Black', 'Brown']),
  //       ProductAttributeModel(name: 'Size', values: ['EU 30', 'EU 32', 'EU 34']),
  //     ],
  //     productVariations: [
  //       ProductVariationModel(
  //           id: '1',
  //           stock: 16,
  //           price: 36,
  //           salePrice: 12.6,
  //           image: TImages.productImage8,
  //           description:
  //           'Flutter is Google’s mobile UI open source framework to build high-quality native (super fast) interfaces for iOS and Android apps with the unified codebase.',
  //           attributeValue: {'Color': 'Orange', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '2',
  //           stock: 15,
  //           price: 35,
  //           image: TImages.productImage7,
  //           attributeValue: {'Color': 'Black', 'Size': 'EU 32'}),
  //       ProductVariationModel(
  //           id: '3',
  //           stock: 14,
  //           price: 34,
  //           image: TImages.productImage9,
  //           attributeValue: {'Color': 'Brown', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '4',
  //           stock: 13,
  //           price: 33,
  //           image: TImages.productImage7,
  //           attributeValue: {'Color': 'Black', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '5',
  //           stock: 12,
  //           price: 32,
  //           image: TImages.productImage9,
  //           attributeValue: {'Color': 'Brown', 'Size': 'EU 32'}),
  //       ProductVariationModel(
  //           id: '6',
  //           stock: 11,
  //           price: 31,
  //           image: TImages.productImage8,
  //           attributeValue: {'Color': 'Orange', 'Size': 'EU 32'}),
  //     ],
  //     productType: 'ProductType.variable',
  //   ),
  //   ProductModel(
  //     id: '006',
  //     title: 'SAMSUNG Galaxy S9',
  //     stock: 15,
  //     price: 750,
  //     isFeatured: false,
  //     thumbnail: TImages.productImage11,
  //     discription: 'SAMSUNG Galaxy S9 (Pink, 64 GB)  (4 GB RAM), Long Battery timing',
  //     brand: BrandModel(id: '7', image: TImages.appleLogo, name: 'Samsung'),
  //     images: [TImages.productImage11, TImages.productImage12, TImages.productImage13, TImages.productImage12],
  //     salePrice: 650,
  //     sku: 'ABR4568',
  //     categoryId: '2',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Size', values: ['EU34', 'EU32']),
  //       ProductAttributeModel(name: 'Color', values: ['Green', 'Red', 'Blue']),
  //     ],
  //     productType: 'ProductType.single',
  //   ),
  //   ProductModel(
  //     id: '007',
  //     title: 'TOMI Dog food',
  //     stock: 15,
  //     price: 20,
  //     isFeatured: false,
  //     thumbnail: TImages.productImage18,
  //     discription:
  //     'This is a Product description for TOMI Dog food. There are more things that can be added but i am just practicing and nothing else.',
  //     brand: BrandModel(id: '7', image: TImages.appleLogo, name: 'Tomi'),
  //     salePrice: 10,
  //     sku: 'ABR4568',
  //     categoryId: '4',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Size', values: ['EU34', 'EU32']),
  //       ProductAttributeModel(name: 'Color', values: ['Green', 'Red', 'Blue']),
  //     ],
  //     productType: 'ProductType.single',
  //   ),
  //   //008 after 040
  //   ProductModel(
  //     id: '009',
  //     title: 'Nike Air Jordon 19 Blue',
  //     stock: 15,
  //     price: 400,
  //     isFeatured: false,
  //     thumbnail: TImages.productImage19,
  //     discription:
  //     'This is a Product description for Nike Air Jordon. There are more things that can be added but i am just practicing and nothing else.',
  //     brand: BrandModel(id: '1', image: TImages.nikeLogo, name: 'Nike'),
  //     images: [TImages.productImage19, TImages.productImage20, TImages.productImage21, TImages.productImage22],
  //     salePrice: 200,
  //     sku: 'ABR4568',
  //     categoryId: '8',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Size', values: ['EU34', 'EU32']),
  //       ProductAttributeModel(name: 'Color', values: ['Green', 'Red', 'Blue']),
  //     ],
  //     productType: 'ProductType.single',
  //   ),
  // ];

  static final List<ProductModel> products = [
    ProductModel(
      id: '010',
      title: 'Adidas Running Shoes Black',
      stock: 25,
      price: 150,
      isFeatured: true,
      thumbnail: TImages.productImage24,
      discription: 'High-performance Adidas running shoes with premium cushioning',
      brand: BrandModel(
          id: '2',
          image: TImages.adidasLogo,
          name: 'Adidas',
          productsCount: 180,
          isFeatured: true),
      images: [TImages.productImage24, TImages.productImage25, TImages.productImage26, TImages.productImage27],
      salePrice: 120,
      sku: 'ADI7891',
      categoryId: '1',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['Black', 'White', 'Grey']),
        ProductAttributeModel(name: 'Size', values: ['EU 38', 'EU 40', 'EU 42', 'EU 44']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '1',
            stock: 20,
            price: 150,
            salePrice: 120,
            image: TImages.productImage24,
            description: 'Premium black Adidas running shoes with boost technology.',
            attributeValue: {'Color': 'Black', 'Size': 'EU 42'}),
        ProductVariationModel(
            id: '2',
            stock: 15,
            price: 150,
            image: TImages.productImage25,
            attributeValue: {'Color': 'White', 'Size': 'EU 40'}),
        ProductVariationModel(
            id: '3',
            stock: 10,
            price: 150,
            image: TImages.productImage26,
            attributeValue: {'Color': 'Grey', 'Size': 'EU 42'}),
        ProductVariationModel(
            id: '4',
            stock: 18,
            price: 150,
            image: TImages.productImage24,
            attributeValue: {'Color': 'Black', 'Size': 'EU 44'}),
      ],
      productType: 'ProductType.variable',
    ),

    ProductModel(
      id: '011',
      title: 'Apple iPhone 14 Pro',
      stock: 30,
      price: 1200,
      isFeatured: true,
      thumbnail: TImages.productImage28,
      discription: 'Latest Apple iPhone 14 Pro with A16 Bionic chip and Pro camera system',
      brand: BrandModel(
          id: '8',
          image: TImages.appleLogo,
          name: 'Apple',
          productsCount: 95,
          isFeatured: true),
      images: [TImages.productImage28, TImages.productImage29, TImages.productImage30],
      salePrice: 1100,
      sku: 'APL1401',
      categoryId: '2',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['Deep Purple', 'Gold', 'Silver', 'Space Black']),
        ProductAttributeModel(name: 'Storage', values: ['128GB', '256GB', '512GB', '1TB']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '1',
            stock: 10,
            price: 1200,
            salePrice: 1100,
            image: TImages.productImage28,
            description: 'iPhone 14 Pro with Dynamic Island and Always-On display.',
            attributeValue: {'Color': 'Deep Purple', 'Storage': '256GB'}),
        ProductVariationModel(
            id: '2',
            stock: 8,
            price: 1400,
            image: TImages.productImage29,
            attributeValue: {'Color': 'Gold', 'Storage': '512GB'}),
        ProductVariationModel(
            id: '3',
            stock: 5,
            price: 1600,
            image: TImages.productImage30,
            attributeValue: {'Color': 'Space Black', 'Storage': '1TB'}),
      ],
      productType: 'ProductType.variable',
    ),

    ProductModel(
      id: '012',
      title: 'Puma Sports Jacket',
      stock: 40,
      price: 89,
      isFeatured: false,
      thumbnail: TImages.productImage31,
      discription: 'Lightweight Puma sports jacket perfect for outdoor activities',
      brand: BrandModel(id: '3', image: TImages.pumaLogo, name: 'Puma'),
      images: [TImages.productImage31, TImages.productImage32, TImages.productImage33],
      salePrice: 70,
      sku: 'PMA5523',
      categoryId: '16',
      productAttributes: [
        ProductAttributeModel(name: 'Size', values: ['S', 'M', 'L', 'XL']),
        ProductAttributeModel(name: 'Color', values: ['Navy', 'Red', 'Black']),
      ],
      productType: 'ProductType.single',
    ),

    ProductModel(
      id: '013',
      title: 'Sony WH-1000XM5 Headphones',
      stock: 20,
      price: 400,
      isFeatured: true,
      thumbnail: TImages.productImage34,
      discription: 'Industry-leading noise canceling wireless headphones with premium sound quality',
      brand: BrandModel(
          id: '9',
          image: TImages.sonyLogo,
          name: 'Sony',
          productsCount: 120,
          isFeatured: true),
      images: [TImages.productImage34, TImages.productImage35, TImages.productImage36],
      salePrice: 350,
      sku: 'SNY1000',
      categoryId: '3',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['Black', 'Silver', 'Midnight Blue']),
      ],
      productType: 'ProductType.single',
    ),

    ProductModel(
      id: '014',
      title: 'Under Armour Gym Bag',
      stock: 35,
      price: 65,
      isFeatured: false,
      thumbnail: TImages.productImage37,
      discription: 'Spacious and durable gym bag with multiple compartments',
      brand: BrandModel(id: '4', image: TImages.underArmourLogo, name: 'Under Armour'),
      images: [TImages.productImage37, TImages.productImage38],
      salePrice: 55,
      sku: 'UAR8844',
      categoryId: '5',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['Black', 'Navy', 'Grey']),
        ProductAttributeModel(name: 'Size', values: ['Medium', 'Large']),
      ],
      productType: 'ProductType.single',
    ),

    ProductModel(
      id: '015',
      title: 'The North Face Backpack',
      stock: 28,
      price: 120,
      isFeatured: true,
      thumbnail: TImages.productImage39,
      discription: 'Durable hiking backpack with 40L capacity and ergonomic design',
      brand: BrandModel(
          id: '5',
          image: TImages.northFaceLogo,
          name: 'The North Face',
          productsCount: 85,
          isFeatured: true),
      images: [TImages.productImage39, TImages.productImage40, TImages.productImage41],
      salePrice: 100,
      sku: 'TNF4012',
      categoryId: '5',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['Black', 'Green', 'Blue']),
        ProductAttributeModel(name: 'Capacity', values: ['30L', '40L', '50L']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '1',
            stock: 12,
            price: 120,
            salePrice: 100,
            image: TImages.productImage39,
            description: 'Versatile backpack suitable for hiking and daily commute.',
            attributeValue: {'Color': 'Black', 'Capacity': '40L'}),
        ProductVariationModel(
            id: '2',
            stock: 8,
            price: 140,
            image: TImages.productImage40,
            attributeValue: {'Color': 'Green', 'Capacity': '50L'}),
        ProductVariationModel(
            id: '3',
            stock: 8,
            price: 100,
            image: TImages.productImage41,
            attributeValue: {'Color': 'Blue', 'Capacity': '30L'}),
      ],
      productType: 'ProductType.variable',
    ),

    ProductModel(
      id: '016',
      title: 'Canon EOS R6 Camera',
      stock: 12,
      price: 2500,
      isFeatured: true,
      thumbnail: TImages.productImage42,
      discription: 'Professional mirrorless camera with 20MP full-frame sensor',
      brand: BrandModel(
          id: '10',
          image: TImages.canonLogo,
          name: 'Canon',
          productsCount: 75,
          isFeatured: true),
      images: [TImages.productImage42, TImages.productImage43, TImages.productImage44],
      salePrice: 2300,
      sku: 'CAN6000',
      categoryId: '6',
      productAttributes: [
        ProductAttributeModel(name: 'Bundle', values: ['Body Only', 'With 24-105mm Lens', 'With 70-200mm Lens']),
      ],
      productType: 'ProductType.single',
    ),

    ProductModel(
      id: '017',
      title: 'Levi\'s Denim Jeans',
      stock: 50,
      price: 80,
      isFeatured: false,
      thumbnail: TImages.productImage45,
      discription: 'Classic Levi\'s 501 original fit jeans in premium denim',
      brand: BrandModel(id: '11', image: TImages.levisLogo, name: 'Levi\'s'),
      images: [TImages.productImage45, TImages.productImage46, TImages.productImage47],
      salePrice: 65,
      sku: 'LEV5011',
      categoryId: '16',
      productAttributes: [
        ProductAttributeModel(name: 'Size', values: ['28', '30', '32', '34', '36']),
        ProductAttributeModel(name: 'Color', values: ['Blue', 'Black', 'Grey']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '1',
            stock: 15,
            price: 80,
            salePrice: 65,
            image: TImages.productImage45,
            description: 'Timeless 501 original fit jeans.',
            attributeValue: {'Color': 'Blue', 'Size': '32'}),
        ProductVariationModel(
            id: '2',
            stock: 12,
            price: 80,
            image: TImages.productImage46,
            attributeValue: {'Color': 'Black', 'Size': '34'}),
        ProductVariationModel(
            id: '3',
            stock: 10,
            price: 80,
            image: TImages.productImage47,
            attributeValue: {'Color': 'Grey', 'Size': '30'}),
      ],
      productType: 'ProductType.variable',
    ),

    ProductModel(
      id: '018',
      title: 'Seiko Automatic Watch',
      stock: 15,
      price: 450,
      isFeatured: true,
      thumbnail: TImages.productImage48,
      discription: 'Elegant Seiko automatic watch with stainless steel band',
      brand: BrandModel(id: '12', image: TImages.seikoLogo, name: 'Seiko'),
      images: [TImages.productImage48, TImages.productImage49, TImages.productImage50],
      salePrice: 400,
      sku: 'SEI7789',
      categoryId: '7',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['Silver', 'Gold', 'Black']),
        ProductAttributeModel(name: 'Band Type', values: ['Stainless Steel', 'Leather']),
      ],
      productType: 'ProductType.single',
    ),

    ProductModel(
      id: '019',
      title: 'Dell XPS 15 Laptop',
      stock: 10,
      price: 1800,
      isFeatured: true,
      thumbnail: TImages.productImage51,
      discription: 'Powerful Dell XPS 15 with Intel i7, 16GB RAM, 512GB SSD',
      brand: BrandModel(
          id: '13',
          image: TImages.dellLogo,
          name: 'Dell',
          productsCount: 65,
          isFeatured: true),
      images: [TImages.productImage51, TImages.productImage52, TImages.productImage53],
      salePrice: 1650,
      sku: 'DEL1501',
      categoryId: '2',
      productAttributes: [
        ProductAttributeModel(name: 'RAM', values: ['16GB', '32GB', '64GB']),
        ProductAttributeModel(name: 'Storage', values: ['512GB', '1TB', '2TB']),
        ProductAttributeModel(name: 'Color', values: ['Silver', 'Black']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '1',
            stock: 5,
            price: 1800,
            salePrice: 1650,
            image: TImages.productImage51,
            description: 'Perfect for professionals and content creators.',
            attributeValue: {'RAM': '16GB', 'Storage': '512GB', 'Color': 'Silver'}),
        ProductVariationModel(
            id: '2',
            stock: 3,
            price: 2200,
            image: TImages.productImage52,
            attributeValue: {'RAM': '32GB', 'Storage': '1TB', 'Color': 'Black'}),
        ProductVariationModel(
            id: '3',
            stock: 2,
            price: 2800,
            image: TImages.productImage53,
            attributeValue: {'RAM': '64GB', 'Storage': '2TB', 'Color': 'Silver'}),
      ],
      productType: 'ProductType.variable',
    ),

    ProductModel(
      id: '020',
      title: 'Yoga Mat Premium',
      stock: 45,
      price: 35,
      isFeatured: false,
      thumbnail: TImages.productImage54,
      discription: 'Non-slip yoga mat with extra cushioning for comfortable practice',
      brand: BrandModel(id: '14', image: TImages.gaiamLogo, name: 'Gaiam'),
      images: [TImages.productImage54, TImages.productImage55],
      salePrice: 28,
      sku: 'GAI3456',
      categoryId: '9',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['Purple', 'Blue', 'Pink', 'Black']),
        ProductAttributeModel(name: 'Thickness', values: ['5mm', '8mm']),
      ],
      productType: 'ProductType.single',
    ),
  ];

  static final List<BrandModel> brands = [

    BrandModel(
      id: '11',
      image: TImages.levisLogo,
      name: 'Levi\'s',
      productsCount: 88,
      isFeatured: false,
    ),
    BrandModel(
      id: '12',
      image: TImages.seikoLogo,
      name: 'Seiko',
      productsCount: 42,
      isFeatured: false,
    ),
    BrandModel(
      id: '13',
      image: TImages.dellLogo,
      name: 'Dell',
      productsCount: 65,
      isFeatured: true,
    ),
    BrandModel(
      id: '14',
      image: TImages.gaiamLogo,
      name: 'Gaiam',
      productsCount: 38,
      isFeatured: false,
    ),
  ];

  /// -- Sorting Filters for search
  static final sortingFilters = [
    SortFilterModel(id: '1', name: 'Name'),
    SortFilterModel(id: '2', name: 'Lowest Price'),
    SortFilterModel(id: '3', name: 'Most Popular'),
    SortFilterModel(id: '4', name: 'Highest Price'),
    SortFilterModel(id: '5', name: 'Newest'),
    SortFilterModel(id: '6', name: 'Most Suitable'),
  ];

}

class SortFilterModel {
  String id;
  String name;

  SortFilterModel({required this.id, required this.name});
}