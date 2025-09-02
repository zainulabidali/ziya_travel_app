import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wishlist_provider.dart';

class WishlistScreen extends StatelessWidget {
  final TextEditingController _wishlistController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = Provider.of<WishlistProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Wishlist',style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _wishlistController,
                    decoration: InputDecoration(
                      labelText: 'Add place to wishlist',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    if (_wishlistController.text.isNotEmpty) {
                      wishlistProvider.addWishlistItem(_wishlistController.text);
                      _wishlistController.clear();
                    }
                  },
                  child: Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: wishlistProvider.wishlistItems.isEmpty
                ? Center(
                    child: Image.asset("assets/png.png")                  )
                : ListView.builder(
                    itemCount: wishlistProvider.wishlistItems.length,
                    itemBuilder: (context, index) {
                      final item = wishlistProvider.wishlistItems[index];
                      return ListTile(
                        title: Text(item),
                        trailing: IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text('Remove Item'),
                                content: Text('Are you sure you want to remove this item?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      wishlistProvider.deleteWishlistItem(index);
                                      Navigator.pop(context);
                                    },
                                    child: Text('Remove'),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}