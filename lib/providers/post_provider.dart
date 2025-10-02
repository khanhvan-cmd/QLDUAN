import 'package:flutter/foundation.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';

class PostProvider extends ChangeNotifier {
  final _apiService = ApiService();

  List<PostModel> _posts = [];
  List<CategoryModel> _categories = [];
  PostModel? _selectedPost;
  bool _isLoading = false;
  String? _errorMessage;
  String? _selectedCategoryId;

  List<PostModel> get posts => _posts;
  List<CategoryModel> get categories => _categories;
  PostModel? get selectedPost => _selectedPost;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get selectedCategoryId => _selectedCategoryId;

  // Get all posts
  Future<void> getPosts({String? categoryId}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _posts = await _apiService.getPosts(categoryId: categoryId);
      _selectedCategoryId = categoryId;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get post by ID
  Future<void> getPostById(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _selectedPost = await _apiService.getPostById(id);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get categories
  Future<void> getCategories() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _categories = await _apiService.getCategories();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Filter by category
  void filterByCategory(String? categoryId) {
    getPosts(categoryId: categoryId);
  }

  // Search posts
  Future<void> searchPosts(String query) async {
    _isLoading = true;
    notifyListeners();

    try {
      final allPosts = await _apiService.getPosts();
      _posts = allPosts.where((post) {
        final title = post.title?.toLowerCase() ?? '';
        final content = post.content?.toLowerCase() ?? '';
        final searchQuery = query.toLowerCase();

        return title.contains(searchQuery) || content.contains(searchQuery);
      }).toList();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Clear selected post
  void clearSelectedPost() {
    _selectedPost = null;
    notifyListeners();
  }
}