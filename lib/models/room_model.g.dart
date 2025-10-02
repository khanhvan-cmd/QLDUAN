// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RoomModel _$RoomModelFromJson(Map<String, dynamic> json) => RoomModel(
      id: json['id'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      area: (json['area'] as num?)?.toDouble(),
      address: json['address'] as String?,
      district: json['district'] as String?,
      ward: json['ward'] as String?,
      city: json['city'] as String?,
      roomType: json['roomType'] as String?,
      status: json['status'] as String?,
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      ownerId: json['ownerId'] as String?,
      ownerName: json['ownerName'] as String?,
      ownerPhone: json['ownerPhone'] as String?,
      ownerEmail: json['ownerEmail'] as String?,
      amenities: (json['amenities'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as bool),
      ),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      views: (json['views'] as num?)?.toInt(),
      isFeatured: json['isFeatured'] as bool?,
      deposit: (json['deposit'] as num?)?.toDouble(),
      electricityPrice: json['electricityPrice'] as String?,
      waterPrice: json['waterPrice'] as String?,
      internetPrice: json['internetPrice'] as String?,
    );

Map<String, dynamic> _$RoomModelToJson(RoomModel instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
      'area': instance.area,
      'address': instance.address,
      'district': instance.district,
      'ward': instance.ward,
      'city': instance.city,
      'roomType': instance.roomType,
      'status': instance.status,
      'images': instance.images,
      'ownerId': instance.ownerId,
      'ownerName': instance.ownerName,
      'ownerPhone': instance.ownerPhone,
      'ownerEmail': instance.ownerEmail,
      'amenities': instance.amenities,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'views': instance.views,
      'isFeatured': instance.isFeatured,
      'deposit': instance.deposit,
      'electricityPrice': instance.electricityPrice,
      'waterPrice': instance.waterPrice,
      'internetPrice': instance.internetPrice,
    };
