import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task/Add_Form/form_screen.dart';
import 'listing_controller.dart';

class ListingScreen extends StatelessWidget {
  const ListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ListingController()..loadData(context),
      child: const _ListingView(),
    );
  }
}

class _ListingView extends StatelessWidget {
  const _ListingView();

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<ListingController>(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Address Listing'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF74ABE2), Color(0xFF5563DE)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: controller.isLoading
              ? const Center(child: CircularProgressIndicator(color: Colors.white))
              : controller.addressList.isEmpty
              ? const Center(
            child: Text(
              'No addresses found ',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          )
              : RefreshIndicator(
            color: Colors.white,
            backgroundColor: Colors.indigo,
            onRefresh: () => controller.loadData(context),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              itemCount: controller.addressList.length,
              itemBuilder: (context, index) {
                final item = controller.addressList[index];
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOut,
                  child: Dismissible(
                    key: ValueKey(item['id']),
                    background: Container(
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 20),
                      child: const Icon(Icons.edit, color: Colors.white, size: 28),
                    ),
                    secondaryBackground: Container(
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      child: const Icon(Icons.delete, color: Colors.white, size: 28),
                    ),
                    confirmDismiss: (direction) async {
                      if (direction == DismissDirection.startToEnd) {
                        // Swipe Right = Edit
                        final updated = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FormScreen(
                              isEdit: true,
                              addressData: item,
                            ),
                          ),
                        );
                        if (updated == true) {
                          controller.loadData(context);
                        }
                        return false; // Prevent automatic dismiss
                      } else {
                        // Swipe Left = Delete
                        await controller.deleteItem(context, item['id']);
                        return true;
                      }
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 5,
                      shadowColor: Colors.black26,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: const CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.indigo,
                          child: Icon(Icons.home, color: Colors.white),
                        ),
                        title: Text(
                          item['name'] ?? '',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                        subtitle: Text(
                          '${item['street'] ?? ''}, ${item['city'] ?? ''}',
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                        // 🟢 Added Edit Button inside card too
                        trailing: IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blueAccent),
                          onPressed: () async {
                            final updated = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => FormScreen(
                                  isEdit: true,
                                  addressData: item,
                                ),
                              ),
                            );
                            if (updated == true) {
                              controller.loadData(context);
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final added = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FormScreen()),
          );
          if (added == true) {
            controller.loadData(context);
          }
        },
        backgroundColor: Colors.deepPurpleAccent,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Add Address",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
