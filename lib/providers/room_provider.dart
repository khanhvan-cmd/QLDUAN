import 'package:flutter/foundation.dart';
import '../models/room_model.dart';
import '../models/room_filter.dart';
import '../services/api_service.dart';

class RoomProvider extends ChangeNotifier {
  final _apiService = ApiService();

  List<RoomModel> _rooms = [];
  RoomModel? _selectedRoom;
  bool _isLoading = false;
  String? _errorMessage;
  RoomFilter _filter = RoomFilter();
  int _currentPage = 1;
  bool _hasMore = true;

  List<RoomModel> get rooms => _rooms;
  RoomModel? get selectedRoom => _selectedRoom;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  RoomFilter get filter => _filter;
  bool get hasMore => _hasMore;

  // Get rooms with filter
  Future<void> getRooms({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _rooms = [];
      _hasMore = true;
    }

    if (_isLoading || !_hasMore) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final newRooms = await _apiService.getRooms(
        page: _currentPage,
        limit: 20,
        filter: _filter,
      );

      if (newRooms.isEmpty) {
        _hasMore = false;
      } else {
        _rooms.addAll(newRooms);
        _currentPage++;
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get room by ID
  Future<void> getRoomById(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _selectedRoom = await _apiService.getRoomById(id);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Create room
  Future<bool> createRoom(RoomModel room) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final newRoom = await _apiService.createRoom(room);
      _rooms.insert(0, newRoom);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update room
  Future<bool> updateRoom(String id, RoomModel room) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updatedRoom = await _apiService.updateRoom(id, room);
      final index = _rooms.indexWhere((r) => r.id == id);
      if (index != -1) {
        _rooms[index] = updatedRoom;
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Delete room
  Future<bool> deleteRoom(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _apiService.deleteRoom(id);
      _rooms.removeWhere((r) => r.id == id);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Apply filter
  void applyFilter(RoomFilter filter) {
    _filter = filter;
    getRooms(refresh: true);
  }

  // Clear filter
  void clearFilter() {
    _filter = RoomFilter();
    getRooms(refresh: true);
  }

  // Search rooms
  Future<void> searchRooms(String query) async {
    _isLoading = true;
    notifyListeners();

    try {
      final allRooms = await _apiService.getRooms();
      _rooms = allRooms.where((room) {
        final title = room.title?.toLowerCase() ?? '';
        final address = room.address?.toLowerCase() ?? '';
        final district = room.district?.toLowerCase() ?? '';
        final searchQuery = query.toLowerCase();

        return title.contains(searchQuery) ||
            address.contains(searchQuery) ||
            district.contains(searchQuery);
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

  // Clear selected room
  void clearSelectedRoom() {
    _selectedRoom = null;
    notifyListeners();
  }
}