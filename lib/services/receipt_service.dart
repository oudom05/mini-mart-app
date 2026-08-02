import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/models.dart';

class ReceiptService {
  // ============================================================================
  // 📍 1. UI Dialog Preview ເທິງໜ້າຈໍ (ດີຊາຍງາມ ຄືໃບບິນ Slip ແທ້ + ລາວ 100%)
  // ============================================================================
  static void showReceiptPreview(
    BuildContext context, {
    required int queueNumber,
    required List<CartItem> items,
    required double grandTotal,
    required double cashReceived,
    required double change,
    required String paymentMethod,
    Customer? customer,
    int earnedPoints = 0,
  }) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: 350,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ---------------- Header Dialog ----------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('🧾 ໃບບິນຊຳລະເງິນ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey)),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const Divider(height: 10),
              const SizedBox(height: 10),

              // ---------------- Slip Container (ໃບບິນ) ----------------
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  children: [
                    const Text('COFFEE POS', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                    const SizedBox(height: 8),
                    
                    // Box ເລກຄິວ
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'ຄິວທີ: #$queueNumber',
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text('ວັນທີ: ${DateTime.now().toString().substring(0, 16)}', style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                    
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Divider(thickness: 1, height: 1),
                    ),

                    // ລາຍການສິນຄ້າ
                    ...items.map((item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: Text('${item.product.name} x${item.quantity}', style: const TextStyle(fontSize: 13))),
                          Text('${(item.product.price * item.quantity).toStringAsFixed(0)} ₭', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    )),

                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Divider(thickness: 1, height: 1),
                    ),

                    // ຍອດລວມ & ການຊຳລະ
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('ຍອດລວມ:', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        Text('${grandTotal.toStringAsFixed(0)} ₭', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('ຮັບເງິນ (${paymentMethod == 'cash' ? 'ເງິນສົດ' : 'ໂອນ QR'}):', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                        Text('${cashReceived.toStringAsFixed(0)} ₭', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                      ],
                    ),
                    if (paymentMethod == 'cash') ...[
                      const SizedBox(height: 2),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('ເງິນທອນ:', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                          Text('${change.toStringAsFixed(0)} ₭', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                        ],
                      ),
                    ],

                    // ແຕ້ມສະສົມ (ຖ້າມີ)
                    if (customer != null) ...[
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Divider(thickness: 1, height: 1),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('ລູກຄ້າ: ${customer.name}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
                          Text('+$earnedPoints ແຕ້ມ', style: const TextStyle(fontSize: 11, color: Colors.amber, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],

                    const SizedBox(height: 12),
                    const Text('--- ຂອບໃຈທີ່ໃຊ້ອຸດໜູນ! ---', style: TextStyle(fontSize: 11, color: Colors.grey)),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ---------------- ປຸ່ມ Action ----------------
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.print, color: Colors.white),
                  label: const Text('ພິມໃບບິນ (Print Slip)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  onPressed: () {
                    printReceipt(
                      queueNumber: queueNumber,
                      items: items,
                      grandTotal: grandTotal,
                      cashReceived: cashReceived,
                      change: change,
                      paymentMethod: paymentMethod,
                      customer: customer,
                      earnedPoints: earnedPoints,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================================
  // 📍 2. ຟັງຊັນສັ່ງ Print PDF ຫາ Thermal Printer (ແກ້ FontWeight.black)
  // ============================================================================
  static Future<void> printReceipt({
    required int queueNumber,
    required List<CartItem> items,
    required double grandTotal,
    required double cashReceived,
    required double change,
    required String paymentMethod,
    Customer? customer,
    int earnedPoints = 0,
  }) async {
    final fontData = await NetworkAssetBundle(Uri.parse('https://github.com/google/fonts/raw/main/ofl/notosanslao/NotoSansLao-Regular.ttf')).load('');
    final ttfFont = pw.Font.ttf(fontData);

    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.roll80,
        build: (pw.Context ctx) {
          return pw.Theme(
            data: pw.ThemeData.withFont(base: ttfFont, bold: ttfFont),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Center(
                  child: pw.Column(
                    children: [
                      pw.Text('COFFEE POS', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 4),
                      pw.Container(
                        padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: pw.BoxDecoration(border: pw.Border.all(width: 1.5)),
                        child: pw.Text('ຄິວທີ: #$queueNumber', style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text('ວັນທີ: ${DateTime.now().toString().substring(0, 16)}', style: const pw.TextStyle(fontSize: 8)),
                    ],
                  ),
                ),
                pw.Divider(thickness: 0.5),
                ...items.map((item) => pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Expanded(child: pw.Text('${item.product.name} x${item.quantity}', style: const pw.TextStyle(fontSize: 8))),
                    pw.Text('${(item.product.price * item.quantity).toStringAsFixed(0)} K', style: const pw.TextStyle(fontSize: 8)),
                  ],
                )),
                pw.Divider(thickness: 0.5),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text('ຍອດລວມ:', style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
                    pw.Text('${grandTotal.toStringAsFixed(0)} K', style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
                  ],
                ),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text('ຮັບເງິນ (${paymentMethod == 'cash' ? 'ເງິນສົດ' : 'ໂອນ QR'}):', style: const pw.TextStyle(fontSize: 8)),
                    pw.Text('${cashReceived.toStringAsFixed(0)} K', style: const pw.TextStyle(fontSize: 8)),
                  ],
                ),
                if (paymentMethod == 'cash')
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text('ເງິນທອນ:', style: const pw.TextStyle(fontSize: 8)),
                      pw.Text('${change.toStringAsFixed(0)} K', style: const pw.TextStyle(fontSize: 8)),
                    ],
                  ),
                if (customer != null) ...[
                  pw.Divider(thickness: 0.5),
                  pw.Text('ລູກຄ້າ: ${customer.name}', style: const pw.TextStyle(fontSize: 8)),
                  pw.Text('ແຕ້ມທີ່ໄດ້ຮັບ: +$earnedPoints | ແຕ້ມລວມ: ${customer.points + earnedPoints}', style: const pw.TextStyle(fontSize: 8)),
                ],
                pw.SizedBox(height: 6),
                pw.Center(child: pw.Text('ຂອບໃຈທີ່ໃຊ້ອຸດໜູນ!', style: const pw.TextStyle(fontSize: 8))),
              ],
            ),
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: 'Receipt_Queue_$queueNumber',
    );
  }
}