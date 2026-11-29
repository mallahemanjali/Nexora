import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';
import '../utils/app_colors.dart';
import '../utils/formatters.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Hemanjali');
  final _phoneController = TextEditingController(text: '+91 98765 43210');
  final _addressController = TextEditingController(
    text: 'Flat 402, Green Meadows, HITEC City',
  );
  final _cityController = TextEditingController(text: 'Hyderabad');
  final _pinController = TextEditingController(text: '500081');
  final _upiIdController = TextEditingController(text: 'hemanjali@okhdfcbank');

  String _selectedPaymentMethod = 'Cash on Delivery'; // Default mandatory
  String _selectedUpiApp = 'Google Pay';
  bool _isPlacingOrder = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pinController.dispose();
    _upiIdController.dispose();
    super.dispose();
  }

  Future<void> _handleConfirmOrder() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isPlacingOrder = true;
    });

    final cart = Provider.of<CartProvider>(context, listen: false);
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);

    // Simulate network delay / payment gateway processing
    await Future.delayed(const Duration(milliseconds: 1500));

    if (!mounted) return;

    final fullAddress =
        '${_addressController.text.trim()}, ${_cityController.text.trim()} - ${_pinController.text.trim()}';

    final order = await orderProvider.placeOrder(
      items: cart.items.values.toList(),
      totalAmount: cart.totalAmount,
      subtotal: cart.subtotal,
      shippingFee: cart.shippingFee,
      paymentMethod: _selectedPaymentMethod == 'UPI Payment'
          ? 'UPI Payment ($_selectedUpiApp)'
          : 'Cash on Delivery',
      customerName: _nameController.text.trim(),
      customerPhone: _phoneController.text.trim(),
      deliveryAddress: fullAddress,
    );

    // Clear cart after placing order
    cart.clearCart();

    setState(() {
      _isPlacingOrder = false;
    });

    if (!mounted) return;

    // Navigate to Screen 4 – Order Success
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => OrderSuccessScreen(order: order),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final cartItems = cart.items.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout & Payment'),
      ),
      body: cartItems.isEmpty
          ? const Center(
              child: Text('Your cart is empty. Please add items to checkout.'),
            )
          : Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section 1: Delivery Address
                        _buildSectionHeader(
                          icon: Icons.location_on_outlined,
                          title: 'Delivery Address',
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _nameController,
                                decoration: const InputDecoration(
                                  labelText: 'Full Name',
                                  prefixIcon: Icon(Icons.person_outline),
                                ),
                                validator: (v) => v == null || v.trim().isEmpty
                                    ? 'Please enter your name'
                                    : null,
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _phoneController,
                                keyboardType: TextInputType.phone,
                                decoration: const InputDecoration(
                                  labelText: 'Phone Number',
                                  prefixIcon: Icon(Icons.phone_outlined),
                                ),
                                validator: (v) => v == null || v.trim().isEmpty
                                    ? 'Please enter phone number'
                                    : null,
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _addressController,
                                maxLines: 2,
                                decoration: const InputDecoration(
                                  labelText: 'Street Address / Flat / Building',
                                  prefixIcon: Icon(Icons.home_outlined),
                                ),
                                validator: (v) => v == null || v.trim().isEmpty
                                    ? 'Please enter address'
                                    : null,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: _cityController,
                                      decoration: const InputDecoration(
                                        labelText: 'City',
                                      ),
                                      validator: (v) =>
                                          v == null || v.trim().isEmpty
                                              ? 'City required'
                                              : null,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _pinController,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        labelText: 'PIN Code',
                                      ),
                                      validator: (v) =>
                                          v == null || v.trim().isEmpty
                                              ? 'PIN required'
                                              : null,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Section 2: Order Items Summary
                        _buildSectionHeader(
                          icon: Icons.shopping_basket_outlined,
                          title: 'Order Summary (${cart.totalQuantity} items)',
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            children: [
                              ...cartItems.map((item) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12.0),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Container(
                                          width: 44,
                                          height: 44,
                                          color: AppColors.surfaceVariant,
                                          child: Image.network(
                                            item.product.imageUrl,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) =>
                                                const Icon(Icons.image,
                                                    size: 20),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.product.name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.textPrimary,
                                              ),
                                            ),
                                            Text(
                                              'Qty: ${item.quantity} × ${Formatters.formatPrice(item.product.price)}',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: AppColors.textSecondary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        Formatters.formatPrice(item.totalPrice),
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                              const Divider(color: AppColors.border),
                              const SizedBox(height: 8),
                              _buildPriceRow('Items Subtotal',
                                  Formatters.formatPrice(cart.subtotal)),
                              const SizedBox(height: 6),
                              _buildPriceRow(
                                'Delivery Fee',
                                cart.shippingFee == 0
                                    ? 'FREE'
                                    : Formatters.formatPrice(cart.shippingFee),
                                isFree: cart.shippingFee == 0,
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Total Payable Amount',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    Formatters.formatPrice(cart.totalAmount),
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Section 3: Payment Method Options
                        _buildSectionHeader(
                          icon: Icons.payment_outlined,
                          title: 'Payment Method',
                        ),
                        const SizedBox(height: 12),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: RadioGroup<String>(
                            groupValue: _selectedPaymentMethod,
                            onChanged: (String? value) {
                              if (value != null) {
                                setState(() {
                                  _selectedPaymentMethod = value;
                                });
                              }
                            },
                            child: Column(
                              children: [
                                RadioListTile<String>(
                                  value: 'Cash on Delivery',
                                  activeColor: AppColors.primary,
                                  title: const Row(
                                    children: [
                                      Icon(Icons.payments_outlined,
                                          color: AppColors.primary),
                                      SizedBox(width: 10),
                                      Text(
                                        'Cash on Delivery',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  subtitle: const Text(
                                    'Pay with cash or card upon delivery (Mandatory option)',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ),
                                const Divider(
                                    height: 1, color: AppColors.border),
                                RadioListTile<String>(
                                  value: 'UPI Payment',
                                  activeColor: AppColors.primary,
                                  title: const Row(
                                    children: [
                                      Icon(
                                        Icons.account_balance_wallet_outlined,
                                        color: AppColors.accent,
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        'UPI Payment',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  subtitle: const Text(
                                    'Pay instantly via Google Pay, PhonePe, Paytm, or UPI ID (Simulated)',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ),
                                if (_selectedPaymentMethod == 'UPI Payment')
                                  Container(
                                    padding: const EdgeInsets.fromLTRB(
                                        16, 0, 16, 16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const SizedBox(height: 8),
                                        const Text(
                                          'Select UPI App:',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Row(
                                          children: [
                                            _buildUpiOption('Google Pay',
                                                Icons.g_mobiledata),
                                            const SizedBox(width: 8),
                                            _buildUpiOption(
                                                'PhonePe', Icons.phone_android),
                                            const SizedBox(width: 8),
                                            _buildUpiOption(
                                                'Paytm', Icons.account_balance),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        TextFormField(
                                          controller: _upiIdController,
                                          decoration: const InputDecoration(
                                            labelText: 'Or enter UPI ID / VPA',
                                            prefixIcon: Icon(
                                                Icons.alternate_email,
                                                size: 20),
                                            hintText: 'username@bank',
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
// Bottom Sticky Place Order Button
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: const Border(
                          top: BorderSide(color: AppColors.border)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 16,
                          offset: const Offset(0, -4),
                        ),
                      ],
                    ),
                    child: SafeArea(
                      child: ElevatedButton(
                        onPressed: _isPlacingOrder ? null : _handleConfirmOrder,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          minimumSize: const Size.fromHeight(52),
                        ),
                        child: _isPlacingOrder
                            ? const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Text(
                                    'Confirming Order...',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.lock_outline, size: 18),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Confirm Order (${Formatters.formatPrice(cart.totalAmount)})',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildSectionHeader({required IconData icon, required String title}) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isFree = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style:
                const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isFree ? AppColors.success : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildUpiOption(String name, IconData icon) {
    final isSelected = _selectedUpiApp == name;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedUpiApp = name;
          });
        },
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.08)
                : AppColors.surfaceVariant,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              Icon(icon,
                  size: 22,
                  color:
                      isSelected ? AppColors.primary : AppColors.textSecondary),
              const SizedBox(height: 4),
              Text(
                name,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? AppColors.primary : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
