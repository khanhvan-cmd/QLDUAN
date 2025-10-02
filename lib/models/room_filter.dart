class RoomFilter {
  final String? district;
  final String? roomType;
  final double? minPrice;
  final double? maxPrice;
  final String? status; // thêm trường status để lọc theo trạng thái

  RoomFilter({
    this.district,
    this.roomType,
    this.minPrice,
    this.maxPrice,
    this.status, // thêm vào constructor
  });
}