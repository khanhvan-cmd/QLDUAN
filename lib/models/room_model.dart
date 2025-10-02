import 'package:json_annotation/json_annotation.dart';

part 'room_model.g.dart';

@JsonSerializable()
class RoomModel {
  final String? id;
  final String? title;
  final String? description;
  final double? price;
  final double? area;
  final String? address;
  final String? district;
  final String? ward;
  final String? city;
  final String? roomType;
  final String? status;
  final List<String>? images;
  final String? ownerId;
  final String? ownerName;
  final String? ownerPhone;
  final String? ownerEmail;
  final Map<String, bool>? amenities;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? views;
  final bool? isFeatured;
  final double? deposit;
  final String? electricityPrice;
  final String? waterPrice;
  final String? internetPrice;

  RoomModel({
    this.id,
    this.title,
    this.description,
    this.price,
    this.area,
    this.address,
    this.district,
    this.ward,
    this.city,
    this.roomType,
    this.status,
    this.images,
    this.ownerId,
    this.ownerName,
    this.ownerPhone,
    this.ownerEmail,
    this.amenities,
    this.createdAt,
    this.updatedAt,
    this.views,
    this.isFeatured,
    this.deposit,
    this.electricityPrice,
    this.waterPrice,
    this.internetPrice,
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) => _$RoomModelFromJson(json);
  Map<String, dynamic> toJson() => _$RoomModelToJson(this);

  // Mock data
  static List<RoomModel> getMockRooms() {
    return [
    RoomModel(
      id: '1',
      title: 'Phòng trọ cao cấp Quận 1',
      description: 'Phòng trọ đầy đủ tiện nghi, gần trung tâm thành phố, an ninh 24/7',
      price: 5000000,
      area: 25,
      address: '123 Nguyễn Huệ',
      district: 'Quận 1',
      ward: 'Phường Bến Nghé',
      city: 'TP. Hồ Chí Minh',
      roomType: 'Phòng studio',
      status: 'Còn trống',
      images: [
        'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
        'https://images.unsplash.com/photo-1502672260066-6bc36a0a03c9?w=800',
        'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
      ],
      ownerId: '4',
      ownerName: 'Phạm Thị Chủ Trọ',
      ownerPhone: '0904567890',
      ownerEmail: 'landlord@gmail.com',
      amenities: {
        'wifi': true,
        'airConditioner': true,
        'parking': true,
        'kitchen': true,
        'washingMachine': true,
        'refrigerator': true,
        'waterHeater': true,
        'security': true,
      },
      createdAt: DateTime.now().subtract(Duration(days: 15)),
      updatedAt: DateTime.now().subtract(Duration(days: 2)),
      views: 1234,
      isFeatured: true,
      deposit: 5000000,
      electricityPrice: '3,500đ/kWh',
      waterPrice: '20,000đ/m³',
      internetPrice: 'Miễn phí',
    ),
    RoomModel(
    id: '2',
    title: 'Phòng trọ sinh viên Bình Thạnh',
    description: 'Phòng trọ giá rẻ dành cho sinh viên, gần trường đại học',
    price: 2000000,
    area: 15,
    address: '456 Điện Biên Phủ',
    district: 'Bình Thạnh',
    ward: 'Phường 15',
    city: 'TP. Hồ Chí Minh',
    roomType: 'Phòng ở ghép',
    status: 'Còn trống',
    images: [
    'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?w=800',
    'https://images.unsplash.com/photo-1556020685-ae41abfc9365?w=800',
    ],
    ownerId: '4',
    ownerName: 'Phạm Thị Chủ Trọ',
    ownerPhone: '0904567890',
    ownerEmail: 'landlord@gmail.com',
    amenities: {
    'wifi': true,
    'airConditioner': false,
    'parking': true,
    'kitchen': false,
    'washingMachine': true,
    'refrigerator': false,
    'waterHeater': true,
    'security': true,
    },
    createdAt: DateTime.now().subtract(Duration(days: 7)),
    updatedAt: DateTime.now().subtract(Duration(days: 1)),
    views: 567,
    isFeatured: false,
    deposit: 2000000,
    electricityPrice: '3,500đ/kWh',
    waterPrice: '20,000đ/m³',
      internetPrice: 'Miễn phí',
    ),
    ];
  }
  }