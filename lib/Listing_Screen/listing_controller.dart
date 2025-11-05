import 'package:flutter/material.dart';
import 'package:task/API/api_service.dart';

class ListingController extends ChangeNotifier {
  List<dynamic> addressList = [];
  bool isLoading = false;

  // Load all address data
  Future<void> loadData(BuildContext context) async {
    try {
      isLoading = true;
      notifyListeners();

      final data = await ApiService.fetchAddresses();
      addressList = data;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load data: $e')),
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Delete address
  Future<void> deleteItem(BuildContext context, String id) async {
    final success = await ApiService.deleteAddress(int.parse(id));
    if (success) {
      addressList.removeWhere((item) => item['id'] == id);
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Deleted successfully!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to delete address')),
      );
    }
  }
}
