import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/product_model.dart';

class ProductRepositoryMock implements ProductRepository {
  static final List<ProductModel> _products = [

    // 🧶 TEXTILES
    ProductModel(
      id: 1,
      name: 'Manta Qero Tradicional',
      description: 'Manta tejida',
      price: 180,
      category: 'textiles',
      imageUrl: 'https://d15yqn4xt8exgp.cloudfront.net/media/products/TTP000285/inka-products-tissu-traditionnel-du-cusco-tisse-main-motifs-ethniques-1-20210925021840.jpeg',
      stock: 10,
      artisan: 'María Quispe',
      origin: 'Cusco',
    ),
    ProductModel(
      id: 2,
      name: 'Chullo Andino',
      description: 'Gorro',
      price: 40,
      category: 'textiles',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/db/SKOUFI.JPG/330px-SKOUFI.JPG',
      stock: 15,
      artisan: 'Juan Huamán',
      origin: 'Cusco',
    ),
    ProductModel(
      id: 5,
      name: 'Poncho Tradicional',
      description: 'Ropa',
      price: 200,
      category: 'textiles',
      imageUrl: 'https://i.etsystatic.com/5479130/r/il/17072b/1961634632/il_fullxfull.1961634632_rmwy.jpg',
      stock: 5,
      artisan: 'Carlos Mamani',
      origin: 'Ayacucho',
    ),
    ProductModel(
      id: 8,
      name: 'Bufanda Alpaca',
      description: 'Abrigo',
      price: 70,
      category: 'textiles',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRIQP004Rivzb-uF9waM_NvJf_X2IsqJFt5-g&s',
      stock: 14,
      artisan: 'Julia Choque',
      origin: 'Cusco',
    ),
    ProductModel(
      id: 10,
      name: 'Sombrero Andino',
      description: 'Sombrero',
      price: 60,
      category: 'textiles',
      imageUrl: 'https://t3.ftcdn.net/jpg/11/48/51/20/360_F_1148512033_oLPiqvw3oKslO3FU1v3GVMqRsqSnguJa.jpg',
      stock: 9,
      artisan: 'Miguel Huamán',
      origin: 'Cusco',
    ),

    // 🏺 CERÁMICA
    ProductModel(
      id: 3,
      name: 'Cerámica Inca',
      description: 'Arte',
      price: 80,
      category: 'ceramica',
      imageUrl: 'https://blog.incarail.com/wp-content/uploads/2024/10/Ceramica-Inca.jpg',
      stock: 8,
      artisan: 'Luis Condori',
      origin: 'Pisac',
    ),

    // 💍 JOYERÍA
    ProductModel(
      id: 4,
      name: 'Pulsera Andina',
      description: 'Accesorio',
      price: 20,
      category: 'joyeria',
      imageUrl: 'https://inkayperu.com/wp-content/uploads/2024/04/joyas-inkay_brazalete_arcoiris-andino_plata-ley-950_piedras-peruanas_spondyluz_nacar_crisocola_turquesa_sodalita-5.jpg',
      stock: 25,
      artisan: 'Ana Flores',
      origin: 'Cusco',
    ),
    ProductModel(
      id: 9,
      name: 'Aretes Artesanales',
      description: 'Joyería',
      price: 25,
      category: 'joyeria',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTrZJRwUHQedPIrhcmLEx41Dq_8l-V_s7cGpg&s',
      stock: 30,
      artisan: 'Lucía Ramos',
      origin: 'Cusco',
    ),

    // 🪵 MADERA
    ProductModel(
      id: 6,
      name: 'Mate Burilado',
      description: 'Decoración',
      price: 50,
      category: 'madera',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRgv_0sqX7W-6rNnm6gLhWvQeLWrHq7Lk-4XA&s',
      stock: 12,
      artisan: 'Pedro Quispe',
      origin: 'Ayacucho',
    ),

    // 🎨 PINTURA
    ProductModel(
      id: 7,
      name: 'Escultura Inca',
      description: 'Arte',
      price: 120,
      category: 'pintura',
      imageUrl: 'https://preview.redd.it/three-gold-figurines-peru-inca-civilization-1450-1540-ad-v0-eakp762fhvjc1.jpeg?auto=webp&s=2ac41beb26209eaa37b7f1f8133ba1a69fe41e75',
      stock: 6,
      artisan: 'Rosa Huillca',
      origin: 'Cusco',
    ),
  ];

  static List<ProductEntity> get mockEntities =>
      _products.map((e) => e.toEntity()).toList();

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts() async {
    return Right(mockEntities);
  }

  @override
  Future<Either<Failure, ProductEntity>> getProductById(int id) async {
    try {
      final p = _products.firstWhere((e) => e.id == id);
      return Right(p.toEntity());
    } catch (_) {
      return Left(NotFoundFailure(message: 'Producto no encontrado'));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> searchProducts(String query) async {
    if (query.isEmpty) return const Right([]);

    final q = query.toLowerCase();
    final result = _products.where((e) =>
      e.name.toLowerCase().contains(q) ||
      e.description.toLowerCase().contains(q) ||
      e.artisan.toLowerCase().contains(q)
    ).toList();

    return Right(result.map((e) => e.toEntity()).toList());
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProductsByCategory(
      ProductCategory category) async {
    final result = _products
        .where((e) => e.toEntity().category == category)
        .toList();

    return Right(result.map((e) => e.toEntity()).toList());
  }

  @override
  Future<Either<Failure, void>> cacheProducts(List<ProductEntity> products) async {
    return const Right(null);
  }
}