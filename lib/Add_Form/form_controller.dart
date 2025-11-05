import 'package:flutter/material.dart';
import 'package:task/API/api_service.dart';


class FormController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController streetController = TextEditingController();
  final TextEditingController cityController = TextEditingController();

  bool isLoading = false;

  // Prefill data when editing
  void prefillData(Map<String, dynamic>? data) {
    if (data != null) {
      nameController.text = data['name'] ?? '';
      streetController.text = data['street'] ?? '';
      cityController.text = data['city'] ?? '';
    }
  }

  // Build the data map for API
  Map<String, dynamic> getFormData() {
    return {
      'name': nameController.text.trim(),
      'street': streetController.text.trim(),
      'city': cityController.text.trim(),
    };
  }

  // Handle add or update operation
  Future<bool> handleSubmit({
    required bool isEdit,
    Map<String, dynamic>? addressData,
  }) async {
    final data = getFormData();
    bool success = false;

    if (isEdit && addressData != null) {
      success = await ApiService.updateAddress(
        int.parse(addressData['id']),
        data,
      );
    } else {
      success = await ApiService.addAddress(data);
    }
    return success;
  }

  // Dispose controllers
  void dispose() {
    nameController.dispose();
    streetController.dispose();
    cityController.dispose();
  }
}
