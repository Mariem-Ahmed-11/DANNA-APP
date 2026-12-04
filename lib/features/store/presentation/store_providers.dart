import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/demo_store.dart';

/// One line in the in-memory demo cart.
class CartLine {
  const CartLine({required this.productId, required this.quantity});

  final int productId;
  final int quantity;

  CartLine copyWith({int? quantity}) =>
      CartLine(productId: productId, quantity: quantity ?? this.quantity);
}

/// In-memory cart for the demo store. Nothing is persisted or sent to a
/// backend; it exists only so the design preview behaves like a real shop.
class CartNotifier extends Notifier<List<CartLine>> {
  @override
  List<CartLine> build() => const <CartLine>[];

  void add(int productId, {int quantity = 1}) {
    if (quantity <= 0) return;
    final index = state.indexWhere((line) => line.productId == productId);
    if (index == -1) {
      state = <CartLine>[
        ...state,
        CartLine(productId: productId, quantity: quantity),
      ];
      return;
    }
    final updated = <CartLine>[...state];
    final line = updated[index];
    updated[index] = line.copyWith(quantity: line.quantity + quantity);
    state = updated;
  }

  void increment(int productId) => add(productId);

  void decrement(int productId) {
    final index = state.indexWhere((line) => line.productId == productId);
    if (index == -1) return;
    final line = state[index];
    if (line.quantity <= 1) {
      remove(productId);
      return;
    }
    final updated = <CartLine>[...state];
    updated[index] = line.copyWith(quantity: line.quantity - 1);
    state = updated;
  }

  void setQuantity(int productId, int quantity) {
    if (quantity <= 0) {
      remove(productId);
      return;
    }
    final index = state.indexWhere((line) => line.productId == productId);
    if (index == -1) return;
    final updated = <CartLine>[...state];
    updated[index] = updated[index].copyWith(quantity: quantity);
    state = updated;
  }

  void remove(int productId) {
    state = state
        .where((line) => line.productId != productId)
        .toList(growable: false);
  }

  void clear() => state = const <CartLine>[];
}

final cartProvider = NotifierProvider<CartNotifier, List<CartLine>>(
  CartNotifier.new,
);

int cartQuantity(List<CartLine> lines) =>
    lines.fold<int>(0, (total, line) => total + line.quantity);

int cartSubtotal(List<CartLine> lines) => lines.fold<int>(0, (total, line) {
  final product = demoProductById(line.productId);
  return total + (product?.price ?? 0) * line.quantity;
});

/// A saved demo order. Kept in memory for the current session only.
class DemoOrderItem {
  const DemoOrderItem({
    required this.productId,
    required this.quantity,
    required this.unitPrice,
  });

  final int productId;
  final int quantity;
  final int unitPrice;

  int get lineTotal => unitPrice * quantity;
}

class DemoOrder {
  const DemoOrder({
    required this.reference,
    required this.placedAt,
    required this.items,
    required this.total,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.notes,
  });

  final String reference;
  final DateTime placedAt;
  final List<DemoOrderItem> items;
  final int total;
  final String customerName;
  final String phone;
  final String address;
  final String notes;

  int get quantity => items.fold<int>(0, (sum, item) => sum + item.quantity);
}

class OrdersNotifier extends Notifier<List<DemoOrder>> {
  @override
  List<DemoOrder> build() => const <DemoOrder>[];

  DemoOrder placeOrder({
    required List<CartLine> lines,
    required String customerName,
    required String phone,
    required String address,
    String notes = '',
  }) {
    final items = <DemoOrderItem>[
      for (final line in lines)
        if (demoProductById(line.productId) != null)
          DemoOrderItem(
            productId: line.productId,
            quantity: line.quantity,
            unitPrice: demoProductById(line.productId)!.price,
          ),
    ];
    final total = items.fold<int>(0, (sum, item) => sum + item.lineTotal);
    final order = DemoOrder(
      reference: 'DN-${1001 + state.length}',
      placedAt: DateTime.now(),
      items: List<DemoOrderItem>.unmodifiable(items),
      total: total,
      customerName: customerName,
      phone: phone,
      address: address,
      notes: notes,
    );
    state = <DemoOrder>[order, ...state];
    return order;
  }
}

final ordersProvider = NotifierProvider<OrdersNotifier, List<DemoOrder>>(
  OrdersNotifier.new,
);
