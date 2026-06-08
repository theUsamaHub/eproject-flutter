class BookModel {
  final String id;
  final String title;
  final String slug;
  final String isbn;
  final String description;
  final String coverImage;
  final List<String> images;
  final double price;
  final double? discountPrice;
  final int stockQuantity;
  final int pages;
  final List<String> authorIds;
  final List<String> genreIds;
  final List<String> authorNames;
  final List<String> genreNames;
  final double averageRating;
  final int reviewCount;
  final bool isFeatured;
  final bool isBestseller;
  final bool isNewArrival;
  final String publisher;
  final String language;
  final DateTime publishedDate;

  BookModel({
    required this.id,
    required this.title,
    required this.slug,
    required this.isbn,
    required this.description,
    required this.coverImage,
    required this.images,
    required this.price,
    this.discountPrice,
    required this.stockQuantity,
    required this.pages,
    required this.authorIds,
    required this.genreIds,
    required this.authorNames,
    required this.genreNames,
    required this.averageRating,
    required this.reviewCount,
    required this.isFeatured,
    required this.isBestseller,
    required this.isNewArrival,
    required this.publisher,
    required this.language,
    required this.publishedDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'slug': slug,
      'isbn': isbn,
      'description': description,
      'coverImage': coverImage,
      'images': images,
      'price': price,
      'discountPrice': discountPrice,
      'stockQuantity': stockQuantity,
      'pages': pages,
      'authorIds': authorIds,
      'genreIds': genreIds,
      'authorNames': authorNames,
      'genreNames': genreNames,
      'averageRating': averageRating,
      'reviewCount': reviewCount,
      'isFeatured': isFeatured,
      'isBestseller': isBestseller,
      'isNewArrival': isNewArrival,
      'publisher': publisher,
      'language': language,
      'publishedDate': publishedDate.toIso8601String(),
    };
  }

  factory BookModel.fromMap(Map<String, dynamic> map) {
    return BookModel(
      id: map['id'],
      title: map['title'],
      slug: map['slug'],
      isbn: map['isbn'],
      description: map['description'],
      coverImage: map['coverImage'],
      images: List<String>.from(map['images']),
      price: map['price'],
      discountPrice: map['discountPrice'],
      stockQuantity: map['stockQuantity'],
      pages: map['pages'],
      authorIds: List<String>.from(map['authorIds']),
      genreIds: List<String>.from(map['genreIds']),
      authorNames: List<String>.from(map['authorNames']),
      genreNames: List<String>.from(map['genreNames']),
      averageRating: map['averageRating'],
      reviewCount: map['reviewCount'],
      isFeatured: map['isFeatured'],
      isBestseller: map['isBestseller'],
      isNewArrival: map['isNewArrival'],
      publisher: map['publisher'],
      language: map['language'],
      publishedDate: DateTime.parse(map['publishedDate']),
    );
  }
}

class AuthorModel {
  final String id;
  final String fullName;
  final String bio;
  final String photoImage;

  AuthorModel({
    required this.id,
    required this.fullName,
    required this.bio,
    required this.photoImage,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'bio': bio,
      'photoImage': photoImage,
    };
  }

  factory AuthorModel.fromMap(Map<String, dynamic> map) {
    return AuthorModel(
      id: map['id'],
      fullName: map['fullName'],
      bio: map['bio'],
      photoImage: map['photoImage'],
    );
  }
}

class GenreModel {
  final String id;
  final String name;
  final String slug;
  final String description;
  final String iconImage;

  GenreModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.iconImage,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'iconImage': iconImage,
    };
  }

  factory GenreModel.fromMap(Map<String, dynamic> map) {
    return GenreModel(
      id: map['id'],
      name: map['name'],
      slug: map['slug'],
      description: map['description'],
      iconImage: map['iconImage'],
    );
  }
}

class ReviewModel {
  final String id;
  final String bookId;
  final String userId;
  final String userName;
  final String userPhotoImage;
  final double rating;
  final String title;
  final String body;
  final bool isVerifiedPurchase;
  final int likeCount;
  final DateTime createdAt;

  ReviewModel({
    required this.id,
    required this.bookId,
    required this.userId,
    required this.userName,
    required this.userPhotoImage,
    required this.rating,
    required this.title,
    required this.body,
    required this.isVerifiedPurchase,
    required this.likeCount,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bookId': bookId,
      'userId': userId,
      'userName': userName,
      'userPhotoImage': userPhotoImage,
      'rating': rating,
      'title': title,
      'body': body,
      'isVerifiedPurchase': isVerifiedPurchase,
      'likeCount': likeCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ReviewModel.fromMap(Map<String, dynamic> map) {
    return ReviewModel(
      id: map['id'],
      bookId: map['bookId'],
      userId: map['userId'],
      userName: map['userName'],
      userPhotoImage: map['userPhotoImage'],
      rating: map['rating'],
      title: map['title'],
      body: map['body'],
      isVerifiedPurchase: map['isVerifiedPurchase'],
      likeCount: map['likeCount'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}

class CartItemModel {
  final String bookId;
  final String title;
  final String coverImage;
  final double price;
  int quantity;

  CartItemModel({
    required this.bookId,
    required this.title,
    required this.coverImage,
    required this.price,
    required this.quantity,
  });

  Map<String, dynamic> toMap() {
    return {
      'bookId': bookId,
      'title': title,
      'coverImage': coverImage,
      'price': price,
      'quantity': quantity,
    };
  }

  factory CartItemModel.fromMap(Map<String, dynamic> map) {
    return CartItemModel(
      bookId: map['bookId'],
      title: map['title'],
      coverImage: map['coverImage'],
      price: map['price'],
      quantity: map['quantity'],
    );
  }
}

class OrderModel {
  final String id;
  final String orderNumber;
  final String userId;
  final String status;
  final String paymentMethod;
  final String paymentStatus;
  final List<OrderItemModel> items;
  final AddressModel shippingAddress;
  final double subTotal;
  final double shippingFee;
  final double totalAmount;
  final List<TrackingEntry> trackingHistory;
  final DateTime orderedAt;

  OrderModel({
    required this.id,
    required this.orderNumber,
    required this.userId,
    required this.status,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.items,
    required this.shippingAddress,
    required this.subTotal,
    required this.shippingFee,
    required this.totalAmount,
    required this.trackingHistory,
    required this.orderedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'orderNumber': orderNumber,
      'userId': userId,
      'status': status,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'items': items.map((x) => x.toMap()).toList(),
      'shippingAddress': shippingAddress.toMap(),
      'subTotal': subTotal,
      'shippingFee': shippingFee,
      'totalAmount': totalAmount,
      'trackingHistory': trackingHistory.map((x) => x.toMap()).toList(),
      'orderedAt': orderedAt.toIso8601String(),
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'],
      orderNumber: map['orderNumber'],
      userId: map['userId'],
      status: map['status'],
      paymentMethod: map['paymentMethod'],
      paymentStatus: map['paymentStatus'],
      items: List<OrderItemModel>.from(
          map['items'].map((x) => OrderItemModel.fromMap(x))),
      shippingAddress: AddressModel.fromMap(map['shippingAddress']),
      subTotal: map['subTotal'],
      shippingFee: map['shippingFee'],
      totalAmount: map['totalAmount'],
      trackingHistory: List<TrackingEntry>.from(
          map['trackingHistory'].map((x) => TrackingEntry.fromMap(x))),
      orderedAt: DateTime.parse(map['orderedAt']),
    );
  }
}

class OrderItemModel {
  final String bookId;
  final String title;
  final String coverImage;
  final int quantity;
  final double unitPrice;
  final double totalPrice;

  OrderItemModel({
    required this.bookId,
    required this.title,
    required this.coverImage,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
  });

  Map<String, dynamic> toMap() {
    return {
      'bookId': bookId,
      'title': title,
      'coverImage': coverImage,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'totalPrice': totalPrice,
    };
  }

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    return OrderItemModel(
      bookId: map['bookId'],
      title: map['title'],
      coverImage: map['coverImage'],
      quantity: map['quantity'],
      unitPrice: map['unitPrice'],
      totalPrice: map['totalPrice'],
    );
  }
}

class AddressModel {
  final String id;
  final String label;
  final String street;
  final String city;
  final String country;
  final String? state;
  final String? postalCode;
  final bool isDefault;

  AddressModel({
    required this.id,
    required this.label,
    required this.street,
    required this.city,
    required this.country,
    this.state,
    this.postalCode,
    required this.isDefault,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'label': label,
      'street': street,
      'city': city,
      'country': country,
      'state': state,
      'postalCode': postalCode,
      'isDefault': isDefault,
    };
  }

  factory AddressModel.fromMap(Map<String, dynamic> map) {
    return AddressModel(
      id: map['id'],
      label: map['label'],
      street: map['street'],
      city: map['city'],
      country: map['country'],
      state: map['state'],
      postalCode: map['postalCode'],
      isDefault: map['isDefault'],
    );
  }
}

class TrackingEntry {
  final String status;
  final String message;
  final DateTime timestamp;

  TrackingEntry({
    required this.status,
    required this.message,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'status': status,
      'message': message,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory TrackingEntry.fromMap(Map<String, dynamic> map) {
    return TrackingEntry(
      status: map['status'],
      message: map['message'],
      timestamp: DateTime.parse(map['timestamp']),
    );
  }
}

class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String role;
  final String profileImage;
  final bool isActive;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    required this.profileImage,
    required this.isActive,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'role': role,
      'profileImage': profileImage,
      'isActive': isActive,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      fullName: map['fullName'],
      email: map['email'],
      role: map['role'],
      profileImage: map['profileImage'],
      isActive: map['isActive'],
    );
  }
}
