import 'package:flutter/material.dart';

const _strings = <String, List<String>>{
  // key: [ar, en]
  'app': ['مكتبتي', 'My Library'],
  'home': ['الرئيسية', 'Home'],
  'favorites': ['المفضلة', 'Favorites'],
  'notifications': ['الإشعارات', 'Notifications'],
  'profile': ['الملف الشخصي', 'Profile'],
  'reports': ['التقارير', 'Reports'],
  'search': ['ابحث باسم الكتاب أو المؤلف', 'Search by title or author'],
  'all': ['الكل', 'All'],
  'empty': ['لا يوجد شيء هنا بعد', 'Nothing here yet'],
  'error': ['تعذر تحميل البيانات', 'Could not load data'],
  'retry': ['إعادة المحاولة', 'Retry'],
  'price': ['السعر', 'Price'],
  'available': ['الكمية المتوفرة', 'Available'],
  'description': ['الوصف', 'Description'],
  'borrow': ['استعارة الكتاب', 'Borrow book'],
  'cart': ['السلة', 'Cart'],
  'soon': ['طلب الاستعارة غير مربوط بعد', 'Borrowing is not connected yet'],
  'name': ['الاسم', 'Name'],
  'phone': ['رقم الموبايل', 'Mobile number'],
  'location': ['الموقع', 'Location'],
  'save': ['حفظ التغييرات', 'Save changes'],
  'saved': ['تم حفظ التغييرات', 'Changes saved'],
  'required': ['هذا الحقل مطلوب', 'This field is required'],
  'language': ['اللغة', 'Language'],
  'books': ['عدد الكتب', 'Books'],
  'borrowed': ['كتب مستعارة', 'Borrowed books'],
  'pending': ['طلبات قيد التحضير', 'Orders in preparation'],
  'unpaid': ['طلبات غير مدفوعة', 'Unpaid orders'],
};

extension Tr on BuildContext {
  bool get isAr => Localizations.localeOf(this).languageCode == 'ar';
  String tr(String key) => _strings[key]?[isAr ? 0 : 1] ?? key;
}
