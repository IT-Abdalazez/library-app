import 'package:flutter/material.dart';



enum BookOrderStatus { preparing, shipped, received }
enum PaymentStatus { unpaid, paid }

String orderStatusLabel(BookOrderStatus status) {
  switch (status) {
    case BookOrderStatus.preparing:
      return 'قيد التحضير';
    case BookOrderStatus.shipped:
      return 'تم الإرسال';
    case BookOrderStatus.received:
      return 'مستلمة';
  }
}

String paymentStatusLabel(PaymentStatus status) {
  return status == PaymentStatus.paid ? 'مدفوع' : 'غير مدفوع';
}

class LibraryBook {
  LibraryBook({
    required this.id,
    required this.name,
    required this.category,
    required this.author,
    required this.quantity,
    required this.price,
    required this.description,
  });

  final String id;
  final String name;
  final String category;
  final String author;
  final int quantity;
  final double price;
  final String description;
}

class LibraryOrder {
  LibraryOrder({
    required this.id,
    required this.bookName,
    required this.customerName,
    required this.quantity,
    required this.totalPrice,
    this.status = BookOrderStatus.preparing,
    this.paymentStatus = PaymentStatus.unpaid,
  });

  final String id;
  final String bookName;
  final String customerName;
  final int quantity;
  final double totalPrice;
  BookOrderStatus status;
  PaymentStatus paymentStatus;
}

/// نقطة الدخول المقترحة لواجهات العضو الثالث.
class MemberThreeHome extends StatefulWidget {
  const MemberThreeHome({super.key});

  @override
  State<MemberThreeHome> createState() => _MemberThreeHomeState();
}

class _MemberThreeHomeState extends State<MemberThreeHome> {
  final List<LibraryBook> _books = [
    LibraryBook(
      id: 'b1',
      name: 'الأيام',
      category: 'رواية وسيرة ذاتية',
      author: 'طه حسين',
      quantity: 4,
      price: 3.5,
      description: 'كتاب الأيام من أشهر كتب السيرة الذاتية في الأدب العربي.',
    ),
    LibraryBook(
      id: 'b2',
      name: 'مقدمة ابن خلدون',
      category: 'تاريخ',
      author: 'ابن خلدون',
      quantity: 2,
      price: 5,
      description: 'كتاب في التاريخ والعمران والاجتماع البشري.',
    ),
    LibraryBook(
      id: 'b3',
      name: 'رجال في الشمس',
      category: 'رواية',
      author: 'غسان كنفاني',
      quantity: 6,
      price: 2.5,
      description: 'رواية أدبية للكاتب غسان كنفاني.',
    ),
  ];

  final List<LibraryOrder> _orders = [
    LibraryOrder(
      id: 'ORD-101',
      bookName: 'الأيام',
      customerName: 'أحمد',
      quantity: 1,
      totalPrice: 3.5,
    ),
    LibraryOrder(
      id: 'ORD-102',
      bookName: 'رجال في الشمس',
      customerName: 'سارة',
      quantity: 2,
      totalPrice: 5,
      status: BookOrderStatus.shipped,
      paymentStatus: PaymentStatus.paid,
    ),
  ];

  final Set<String> _favoriteBookIds = {};

  void _addBook(LibraryBook book) {
    setState(() => _books.add(book));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تمت إضافة الكتاب إلى القائمة التجريبية')),
    );
  }

  void _toggleFavorite(String bookId) {
    setState(() {
      if (!_favoriteBookIds.add(bookId)) {
        _favoriteBookIds.remove(bookId);
      }
    });
  }

  void _updateOrder(
    LibraryOrder order, {
    BookOrderStatus? status,
    PaymentStatus? paymentStatus,
  }) {
    setState(() {
      if (status != null) order.status = status;
      if (paymentStatus != null) order.paymentStatus = paymentStatus;
    });
  }

  @override
  Widget build(BuildContext context) {
    final favoriteBooks = _books
        .where((book) => _favoriteBookIds.contains(book.id))
        .toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 5,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('إدارة المكتبة'),
            centerTitle: true,
            bottom: const TabBar(
              isScrollable: true,
              tabs: [
                Tab(icon: Icon(Icons.search), text: 'البحث'),
                Tab(icon: Icon(Icons.add_box_outlined), text: 'إضافة كتاب'),
                Tab(icon: Icon(Icons.receipt_long), text: 'الطلبات'),
                Tab(icon: Icon(Icons.favorite), text: 'المفضلة'),
                Tab(icon: Icon(Icons.bar_chart), text: 'التقارير'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              BookSearchTab(
                books: _books,
                favoriteIds: _favoriteBookIds,
                onFavoriteTap: _toggleFavorite,
              ),
              AddBookTab(onAddBook: _addBook),
              OwnerOrdersTab(
                orders: _orders,
                onUpdateOrder: _updateOrder,
              ),
              FavoritesTab(
                books: favoriteBooks,
                onRemove: _toggleFavorite,
              ),
              ReportsTab(books: _books, orders: _orders),
            ],
          ),
        ),
      ),
    );
  }
}

/// البحث بالاسم أو التصنيف.
class BookSearchTab extends StatefulWidget {
  const BookSearchTab({
    super.key,
    required this.books,
    required this.favoriteIds,
    required this.onFavoriteTap,
  });

  final List<LibraryBook> books;
  final Set<String> favoriteIds;
  final ValueChanged<String> onFavoriteTap;

  @override
  State<BookSearchTab> createState() => _BookSearchTabState();
}

class _BookSearchTabState extends State<BookSearchTab> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredBooks = widget.books.where((book) {
      final query = _query.trim().toLowerCase();
      return book.name.toLowerCase().contains(query) ||
          book.category.toLowerCase().contains(query);
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'ابحث باسم الكتاب أو التصنيف',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() => _query = '');
                },
                icon: const Icon(Icons.close),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: filteredBooks.isEmpty
                ? const Center(child: Text('لا توجد كتب مطابقة للبحث'))
                : ListView.builder(
                    itemCount: filteredBooks.length,
                    itemBuilder: (context, index) {
                      final book = filteredBooks[index];
                      return BookCard(
                        book: book,
                        isFavorite: widget.favoriteIds.contains(book.id),
                        onFavoriteTap: () => widget.onFavoriteTap(book.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

/// إضافة كتاب: الاسم، التصنيف، المؤلف، الكمية، السعر، الوصف.
class AddBookTab extends StatefulWidget {
  const AddBookTab({super.key, required this.onAddBook});

  final ValueChanged<LibraryBook> onAddBook;

  @override
  State<AddBookTab> createState() => _AddBookTabState();
}

class _AddBookTabState extends State<AddBookTab> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _authorController = TextEditingController();
  final _quantityController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _authorController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) return 'هذا الحقل مطلوب';
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final quantity = int.tryParse(_quantityController.text.trim());
    final price = double.tryParse(_priceController.text.trim());

    if (quantity == null || quantity < 0) {
      _showMessage('أدخل كمية صحيحة (صفر أو أكثر)');
      return;
    }
    if (price == null || price < 0) {
      _showMessage('أدخل سعراً صحيحاً (صفر أو أكثر)');
      return;
    }

    widget.onAddBook(
      LibraryBook(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: _nameController.text.trim(),
        category: _categoryController.text.trim(),
        author: _authorController.text.trim(),
        quantity: quantity,
        price: price,
        description: _descriptionController.text.trim(),
      ),
    );

    _formKey.currentState!.reset();
    for (final controller in [
      _nameController,
      _categoryController,
      _authorController,
      _quantityController,
      _priceController,
      _descriptionController,
    ]) {
      controller.clear();
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildField(_nameController, 'اسم الكتاب'),
            _buildField(_categoryController, 'التصنيف'),
            _buildField(_authorController, 'اسم المؤلف'),
            _buildField(
              _quantityController,
              'الكمية المتوفرة',
              keyboardType: TextInputType.number,
            ),
            _buildField(
              _priceController,
              'السعر',
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            _buildField(
              _descriptionController,
              'وصف الكتاب',
              maxLines: 4,
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.add),
                label: const Text('إضافة الكتاب'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(
    TextEditingController controller,
    String label, {
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: _requiredValidator,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

/// طلبات صاحب المكتبة وتحديث حالة الطلب والدفع.
class OwnerOrdersTab extends StatelessWidget {
  const OwnerOrdersTab({
    super.key,
    required this.orders,
    required this.onUpdateOrder,
  });

  final List<LibraryOrder> orders;
  final void Function(
    LibraryOrder order, {
    BookOrderStatus? status,
    PaymentStatus? paymentStatus,
  }) onUpdateOrder;

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return const Center(child: Text('لا توجد طلبات حالياً'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'طلب رقم ${order.id}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text('الزبون: ${order.customerName}'),
                Text('الكتاب: ${order.bookName}'),
                Text('الكمية: ${order.quantity}'),
                Text('الإجمالي: ${order.totalPrice.toStringAsFixed(2)}'),
                const SizedBox(height: 12),
                DropdownButtonFormField<BookOrderStatus>(
                  value: order.status,
                  decoration: const InputDecoration(
                    labelText: 'حالة الطلب',
                    border: OutlineInputBorder(),
                  ),
                  items: BookOrderStatus.values
                      .map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(orderStatusLabel(status)),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      onUpdateOrder(order, status: value);
                    }
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<PaymentStatus>(
                  value: order.paymentStatus,
                  decoration: const InputDecoration(
                    labelText: 'حالة الدفع',
                    border: OutlineInputBorder(),
                  ),
                  items: PaymentStatus.values
                      .map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(paymentStatusLabel(status)),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      onUpdateOrder(order, paymentStatus: value);
                    }
                  },
                ),
                if (order.status == BookOrderStatus.shipped)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      'تم تحديد الطلب كمرسل. تحديث المخزون الفعلي يحتاج ربط Backend.',
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// قائمة الكتب التي أضافها المستخدم إلى المفضلة.
class FavoritesTab extends StatelessWidget {
  const FavoritesTab({
    super.key,
    required this.books,
    required this.onRemove,
  });

  final List<LibraryBook> books;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) {
      return const Center(child: Text('لم تضف أي كتاب إلى المفضلة بعد'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: books.length,
      itemBuilder: (context, index) => BookCard(
        book: books[index],
        isFavorite: true,
        onFavoriteTap: () => onRemove(books[index].id),
      ),
    );
  }
}

/// تقرير أولي من البيانات الموجودة في الذاكرة.
class ReportsTab extends StatelessWidget {
  const ReportsTab({
    super.key,
    required this.books,
    required this.orders,
  });

  final List<LibraryBook> books;
  final List<LibraryOrder> orders;

  @override
  Widget build(BuildContext context) {
    final totalCopies =
        books.fold<int>(0, (total, book) => total + book.quantity);
    final paidOrders = orders
        .where((order) => order.paymentStatus == PaymentStatus.paid)
        .length;
    final unpaidOrders = orders.length - paidOrders;
    final shippedOrders = orders
        .where((order) => order.status == BookOrderStatus.shipped)
        .length;
    final receivedOrders = orders
        .where((order) => order.status == BookOrderStatus.received)
        .length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _ReportTile(title: 'عدد الكتب المختلفة', value: '${books.length}'),
        _ReportTile(title: 'إجمالي النسخ المتوفرة', value: '$totalCopies'),
        _ReportTile(title: 'إجمالي الطلبات', value: '${orders.length}'),
        _ReportTile(title: 'الطلبات المدفوعة', value: '$paidOrders'),
        _ReportTile(title: 'الطلبات غير المدفوعة', value: '$unpaidOrders'),
        _ReportTile(title: 'الطلبات المرسلة', value: '$shippedOrders'),
        _ReportTile(title: 'الطلبات المستلمة', value: '$receivedOrders'),
        const SizedBox(height: 8),
        const Text(
          'هذه أرقام تجريبية محسوبة من بيانات الواجهة الحالية، '
          'وتحتاج لاحقاً إلى ربطها بمصدر البيانات الحقيقي.',
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _ReportTile extends StatelessWidget {
  const _ReportTile({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: Text(
          value,
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}

/// بطاقة كتاب مشتركة للبحث والمفضلة.
class BookCard extends StatelessWidget {
  const BookCard({
    super.key,
    required this.book,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  final LibraryBook book;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.menu_book)),
        title: Text(book.name),
        subtitle: Text(
          '${book.author} • ${book.category}\n'
          'المتوفر: ${book.quantity} • السعر: ${book.price.toStringAsFixed(2)}',
        ),
        isThreeLine: true,
        trailing: IconButton(
          tooltip: isFavorite ? 'إزالة من المفضلة' : 'إضافة للمفضلة',
          onPressed: onFavoriteTap,
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : null,
          ),
        ),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => BookDetailsPage(book: book),
          ),
        ),
      ),
    );
  }
}

/// تفاصيل الكتاب.
class BookDetailsPage extends StatelessWidget {
  const BookDetailsPage({super.key, required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('تفاصيل الكتاب')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Icon(Icons.menu_book, size: 90),
              ),
              const SizedBox(height: 20),
              Text(book.name, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 10),
              Text('المؤلف: ${book.author}'),
              Text('التصنيف: ${book.category}'),
              Text('الكمية: ${book.quantity}'),
              Text('السعر: ${book.price.toStringAsFixed(2)}'),
              const Divider(height: 28),
              Text(
                book.description.isEmpty ? 'لا يوجد وصف للكتاب' : book.description,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
