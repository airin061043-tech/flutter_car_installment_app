// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class CarInputUi extends StatefulWidget {
  const CarInputUi({super.key});

  @override
  State<CarInputUi> createState() => _CarInputUiState();
}

class _CarInputUiState extends State<CarInputUi> {
  final TextEditingController _carPriceCtrl = TextEditingController();
  final TextEditingController _downPaymentCtrl = TextEditingController();
  final TextEditingController _interestCtrl = TextEditingController();

  final List<int> _monthOptions = [24, 36, 48, 60, 72, 84];
  int _selectedMonths = 24;
  double? _monthlyInstallment;

  void _showWarning(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(color: Colors.white, fontSize: 15),
        ),
        backgroundColor: const Color(0xFFE53935),
        behavior: SnackBarBehavior.fixed,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _calculateInstallment() {
    FocusScope.of(context).unfocus();

    final String priceText = _carPriceCtrl.text.trim().replaceAll(',', '');
    final String downText = _downPaymentCtrl.text.trim().replaceAll(',', '');
    final String interestText = _interestCtrl.text.trim().replaceAll(',', '');

    if (priceText.isEmpty) {
      _showWarning('กรุณาป้อนราคารถ');
      return;
    }
    if (downText.isEmpty) {
      _showWarning('กรุณาป้อนเงินดาวน์');
      return;
    }
    if (interestText.isEmpty) {
      _showWarning('กรุณาป้อนดอกเบี้ย');
      return;
    }

    final double? carPrice = double.tryParse(priceText);
    final double? downPercent = double.tryParse(downText);
    final double? interestRate = double.tryParse(interestText);

    if (carPrice == null || downPercent == null || interestRate == null) {
      _showWarning('กรุณาป้อนตัวเลขให้ถูกต้อง');
      return;
    }

    final double downPayment = carPrice * downPercent / 100;
    final double loanAmount = carPrice - downPayment;
    final double totalInterest =
        loanAmount * (interestRate / 100) * (_selectedMonths / 12);
    final double monthly = (loanAmount + totalInterest) / _selectedMonths;

    setState(() {
      _monthlyInstallment = monthly;
    });
  }

  void _resetForm() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() {
      _carPriceCtrl.clear();
      _downPaymentCtrl.clear();
      _interestCtrl.clear();
      _selectedMonths = 24;
      _monthlyInstallment = null;
    });
  }

  @override
  void dispose() {
    _carPriceCtrl.dispose();
    _downPaymentCtrl.dispose();
    _interestCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryDark = Color(0xFF041C2C);
    const Color accentOrange = Color(0xFFFF5722);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF8FA),
      appBar: AppBar(
        backgroundColor: primaryDark,
        centerTitle: true,
        title: const Text(
          'คำนวณงวดรถ',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'คำนวณงวดรถ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Image.asset(
                'assets/images/logo.png',
                width: 110,
                height: 110,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 20),

            // ราคารถ (บาท)
            const Text(
              'ราคารถ (บาท)',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _carPriceCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'เช่น 1,299,990.00 879,000.00',
                hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide(color: Colors.grey.shade500),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // จำนวนเงินดาวน์ (%)
            const Text(
              'จำนวนเงินดาวน์ (%)',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _downPaymentCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'เช่น 15, 20',
                hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide(color: Colors.grey.shade500),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ระยะเวลาผ่อน (เดือน)
            const Text(
              'ระยะเวลาผ่อน (เดือน)',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _monthOptions.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 10,
                childAspectRatio: 2.5,
              ),
              itemBuilder: (context, index) {
                final int month = _monthOptions[index];
                final bool isSelected = _selectedMonths == month;

                return ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _selectedMonths = month;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isSelected ? primaryDark : const Color(0xFFECECEC),
                    foregroundColor:
                        isSelected ? Colors.white : Colors.grey.shade700,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Text(
                    '$month',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),

            // ดอกเบี้ย (ร้อยละต่อปี)
            const Text(
              'ดอกเบี้ย (ร้อยละต่อปี)',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _interestCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'เช่น 1.99, 2.89',
                hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide(color: Colors.grey.shade500),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // ปุ่มคำนวณ
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _calculateInstallment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryDark,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text(
                  'คำนวณ',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // ปุ่มยกเลิก (ล้างข้อมูล)
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _resetForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentOrange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text(
                  'ยกเลิก',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),

            // ส่วนแสดงผลค่างวดรถ
            if (_monthlyInstallment != null) ...[
              const SizedBox(height: 24),
              const Text(
                'ผลค่างวดรถ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E1E1E),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
                decoration: BoxDecoration(
                  color: primaryDark,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    const Text(
                      'ค่างวดรถ',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _monthlyInstallment!.toStringAsFixed(2),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'บาท/เดือน',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}