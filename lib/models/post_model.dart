import 'package:json_annotation/json_annotation.dart';

part 'post_model.g.dart';

@JsonSerializable()
class PostModel {
  final String? id;
  final String? title;
  final String? content;
  final String? excerpt;
  final String? thumbnail;
  final String? categoryId;
  final String? categoryName;
  final String? authorId;
  final String? authorName;
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? publishedAt;
  final int? views;
  final List<String>? tags;

  PostModel({
    this.id,
    this.title,
    this.content,
    this.excerpt,
    this.thumbnail,
    this.categoryId,
    this.categoryName,
    this.authorId,
    this.authorName,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.publishedAt,
    this.views,
    this.tags,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) => _$PostModelFromJson(json);
  Map<String, dynamic> toJson() => _$PostModelToJson(this);

  // Mock data
  static List<PostModel> getMockPosts() {
    return [
      PostModel(
        id: '1',
        title: '10 điều cần biết khi thuê trọ lần đầu',
        content: '''
## Giới thiệu
Thuê trọ lần đầu có thể gây lo lắng cho nhiều bạn sinh viên và người đi làm. Dưới đây là 10 điều quan trọng bạn cần biết.

## 1. Kiểm tra giấy tờ chủ nhà
Đảm bảo chủ nhà có đầy đủ giấy tờ hợp pháp về quyền sở hữu nhà.

## 2. Xem kỹ hợp đồng
Đọc kỹ các điều khoản trong hợp đồng trước khi ký.

## 3. Kiểm tra tiện nghi
Kiểm tra đầy đủ các tiện nghi trong phòng như điện, nước, internet.

## 4. An ninh khu vực
Tìm hiểu về an ninh và môi trường xung quanh.

## 5. Giá cả hợp lý
So sánh giá với các phòng trọ khác trong khu vực.
        ''',
        excerpt: 'Hướng dẫn chi tiết cho người mới thuê trọ lần đầu, từ kiểm tra giấy tờ đến ký hợp đồng.',
        thumbnail: 'https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=800',
        categoryId: '1',
        categoryName: 'Kinh nghiệm thuê trọ',
        authorId: '1',
        authorName: 'Nguyễn Văn Admin',
        status: 'published',
        createdAt: DateTime.now().subtract(Duration(days: 10)),
        updatedAt: DateTime.now().subtract(Duration(days: 10)),
        publishedAt: DateTime.now().subtract(Duration(days: 10)),
        views: 1523,
        tags: ['thuê trọ', 'sinh viên', 'kinh nghiệm'],
      ),
      PostModel(
        id: '2',
        title: 'Xu hướng nhà trọ thông minh 2025',
        content: '''
## Công nghệ trong quản lý nhà trọ
Năm 2025 đánh dấu sự bùng nổ của công nghệ trong lĩnh vực cho thuê nhà trọ.

## Các tính năng nổi bật
- Khóa thông minh
- Thanh toán online
- Quản lý từ xa
- Camera an ninh AI
- Điều khiển thiết bị thông minh

## Lợi ích cho chủ trọ và người thuê
Tiết kiệm thời gian, tăng độ an toàn và tiện lợi.
        ''',
        excerpt: 'Tìm hiểu về xu hướng nhà trọ thông minh và ứng dụng công nghệ trong quản lý.',
        thumbnail: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
        categoryId: '2',
        categoryName: 'Công nghệ',
        authorId: '2',
        authorName: 'Trần Thị Staff',
        status: 'published',
        createdAt: DateTime.now().subtract(Duration(days: 5)),
        updatedAt: DateTime.now().subtract(Duration(days: 5)),
        publishedAt: DateTime.now().subtract(Duration(days: 5)),
        views: 987,
        tags: ['công nghệ', 'smart home', 'xu hướng'],
      ),
      PostModel(
        id: '3',
        title: 'Cách trang trí phòng trọ đẹp với chi phí thấp',
        content: '''
## Ý tưởng trang trí phòng trọ
Phòng trọ nhỏ không có nghĩa là không thể đẹp và ấm cúng.

## Các mẹo hay
1. Sử dụng ánh sáng khéo léo
2. Chọn nội thất đa năng
3. Tận dụng tường để lưu trữ
4. Thêm cây xanh
5. Sử dụng gương để tăng không gian

## Ngân sách
Bạn có thể trang trí đẹp chỉ với 2-3 triệu đồng.
        ''',
        excerpt: 'Hướng dẫn trang trí phòng trọ đẹp, tiện nghi với ngân sách hợp lý.',
        thumbnail: 'https://images.unsplash.com/photo-1556912173-46c336c7fd55?w=800',
        categoryId: '3',
        categoryName: 'Trang trí',
        authorId: '1',
        authorName: 'Nguyễn Văn Admin',
        status: 'published',
        createdAt: DateTime.now().subtract(Duration(days: 3)),
        updatedAt: DateTime.now().subtract(Duration(days: 3)),
        publishedAt: DateTime.now().subtract(Duration(days: 3)),
        views: 2341,
        tags: ['trang trí', 'nội thất', 'tiết kiệm'],
      ),
      PostModel(
        id: '4',
        title: 'Quy trình thuê phòng trọ an toàn',
        content: '''
## Các bước thuê phòng an toàn
Tránh rủi ro khi thuê phòng trọ bằng cách làm theo quy trình này.

## Chi tiết
- Xem phòng trực tiếp
- Kiểm tra giấy tờ
- Ký hợp đồng rõ ràng
- Chụp ảnh hiện trạng
- Giữ bản sao hợp đồng
        ''',
        excerpt: 'Quy trình chuẩn để thuê phòng trọ an toàn, tránh rủi ro.',
        thumbnail: 'https://images.unsplash.com/photo-1554995207-c18c203602cb?w=800',
        categoryId: '1',
        categoryName: 'Kinh nghiệm thuê trọ',
        authorId: '2',
        authorName: 'Trần Thị Staff',
        status: 'published',
        createdAt: DateTime.now().subtract(Duration(days: 1)),
        updatedAt: DateTime.now().subtract(Duration(days: 1)),
        publishedAt: DateTime.now().subtract(Duration(days: 1)),
        views: 456,
        tags: ['an toàn', 'quy trình', 'hợp đồng'],
      ),
    ];
  }
}

@JsonSerializable()
class CategoryModel {
  final String? id;
  final String? name;
  final String? slug;
  final String? description;
  final int? postCount;

  CategoryModel({
    this.id,
    this.name,
    this.slug,
    this.description,
    this.postCount,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => _$CategoryModelFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);

  static List<CategoryModel> getMockCategories() {
    return [
      CategoryModel(
        id: '1',
        name: 'Kinh nghiệm thuê trọ',
        slug: 'kinh-nghiem-thue-tro',
        description: 'Chia sẻ kinh nghiệm và mẹo hay khi thuê trọ',
        postCount: 15,
      ),
      CategoryModel(
        id: '2',
        name: 'Công nghệ',
        slug: 'cong-nghe',
        description: 'Xu hướng và công nghệ mới trong quản lý nhà trọ',
        postCount: 8,
      ),
      CategoryModel(
        id: '3',
        name: 'Trang trí',
        slug: 'trang-tri',
        description: 'Ý tưởng trang trí phòng trọ đẹp',
        postCount: 12,
      ),
      CategoryModel(
        id: '4',
        name: 'Pháp lý',
        slug: 'phap-ly',
        description: 'Thông tin về pháp lý liên quan đến thuê trọ',
        postCount: 6,
      ),
    ];
  }
}