import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';

class WishlistProvider with ChangeNotifier {
  List<String> _wishlistItems = [];

  List<String> get wishlistItems => _wishlistItems;

  // ആരംഭിക്കുമ്പോൾ ഡാറ്റ ലോഡ് ചെയ്യുന്നു
  Future<void> loadWishlist() async {
    final wishlistBox = Hive.box('wishlist');
    _wishlistItems = wishlistBox.values.map((item) => item.toString()).toList();
    notifyListeners();
  }

  // പുതിയ ഐറ്റം വിഷ്ലിസ്റ്റിലേക്ക് ചേർക്കുന്നു
  Future<void> addWishlistItem(String item) async {
    final wishlistBox = Hive.box('wishlist');
    await wishlistBox.add(item);
    _wishlistItems.add(item);
    notifyListeners();
  }

  // ഐറ്റം വിഷ്ലിസ്റ്റിൽ നിന്ന് ഡിലീറ്റ് ചെയ്യുന്നു
  Future<void> deleteWishlistItem(int index) async {
    final wishlistBox = Hive.box('wishlist');
    await wishlistBox.deleteAt(index);
    _wishlistItems.removeAt(index);
    notifyListeners();
  }
}