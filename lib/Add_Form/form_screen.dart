import 'package:flutter/material.dart';
import 'form_controller.dart';

class FormScreen extends StatefulWidget {
  final bool isEdit;
  final Map<String, dynamic>? addressData;

  const FormScreen({super.key, this.isEdit = false, this.addressData});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final FormController _controller = FormController();

  @override
  void initState() {
    super.initState();
    _controller.prefillData(widget.addressData);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _controller.isLoading = true);

    final success = await _controller.handleSubmit(
      isEdit: widget.isEdit,
      addressData: widget.addressData,
    );

    setState(() => _controller.isLoading = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: success ? Colors.green : Colors.redAccent,
          content: Text(
            success
                ? widget.isEdit
                ? 'Address updated successfully!'
                : 'Address added successfully!'
                : 'Operation failed!',
          ),
        ),
      );

      if (success) Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(widget.isEdit ? 'Edit Address' : 'Add Address'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF74ABE2), Color(0xFF5563DE)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9), // 💎 semi-transparent
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 10),
                      _buildTextField(
                        controller: _controller.nameController,
                        label: 'Name',
                        icon: Icons.person_outline,
                        validator: (value) =>
                        value!.isEmpty ? 'Enter a valid name' : null,
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        controller: _controller.streetController,
                        label: 'Street',
                        icon: Icons.location_on_outlined,
                        validator: (value) =>
                        value!.isEmpty ? 'Enter a valid street' : null,
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        controller: _controller.cityController,
                        label: 'City',
                        icon: Icons.apartment_outlined,
                        validator: (value) =>
                        value!.isEmpty ? 'Enter a valid city' : null,
                      ),
                      const SizedBox(height: 30),
                      _controller.isLoading
                          ? const Center(
                        child: CircularProgressIndicator(
                          color: Colors.indigo,
                        ),
                      )
                          : _buildGradientButton(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Gradient submit button
  Widget _buildGradientButton() {
    return ElevatedButton(
      onPressed: _onSubmit,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
      ).copyWith(
        backgroundColor: MaterialStateProperty.all(Colors.transparent),
      ),
      child: Ink(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF5563DE), Color(0xFF74ABE2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Container(
          alignment: Alignment.center,
          constraints: const BoxConstraints(minHeight: 48),
          child: Text(
            widget.isEdit ? 'Update' : 'Submit',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  // Custom styled text field with soft indigo box color
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Colors.black87),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.indigo.shade700),
        prefixIcon: Icon(icon, color: Colors.indigo.shade600),
        filled: true,
        fillColor: Colors.indigo.shade50, // Light indigo box
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.indigo.shade400, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.indigo.shade100),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
      ),
      validator: validator,
    );
  }
}
