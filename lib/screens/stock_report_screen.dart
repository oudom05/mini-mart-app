import 'package:flutter/material.dart';
import 'stock_in_screen.dart';

// ຂໍ້ມູນ Mock Data ສຳລັບສິນຄ້າສຳເລັດຮູບ
final List<Map<String, dynamic>> finishedGoodsMockData = [
  {
    'name': 'Iced Latte (ລາເຕ້ເຢັນ)',
    'category': 'ເຄື່ອງດື່ມ',
    'stock': 12,
    'unit': 'ແກ້ວ',
    'costPrice': '15,000 ກີບ',
    'sellingPrice': '25,000 ກີບ',
    'minStock': 5,
    'bom': 'ເມັດກາເຟ 18g, ນົມສົດ 150ml, แก้ว 16oz',
  },
  {
    'name': 'Matcha Green Tea (ຊາຂຽວ)',
    'category': 'ເຄື່ອງດື່ມ',
    'stock': 3, 
    'unit': 'ແກ້ວ',
    'costPrice': '18,000 ກີບ',
    'sellingPrice': '30,000 ກີບ',
    'minStock': 5,
    'bom': 'ຜົງມັດຊະ 10g, ນົມຂົ້ນ 30ml, ຖົງຊາ',
  },
  {
    'name': 'Croissant (ກຣົວຊອງ)',
    'category': 'ເບເກີຣີ',
    'stock': 15,
    'unit': 'ຊິ້ນ',
    'costPrice': '10,000 ກີບ',
    'sellingPrice': '20,000 ກີບ',
    'minStock': 4,
    'bom': 'แป້ງກຣົວຊອງແຊ່ແຂງ 1 ชິ້ນ, ຖົງເຈ້ຍ',
  },
  {
    'name': 'Americano (ອາເມຣິກາໂນ່)',
    'category': 'ເຄື່ອງດື່ມ',
    'stock': 25,
    'unit': 'ແກ້ວ',
    'costPrice': '8,000 ກີບ',
    'sellingPrice': '18,000 ກີບ',
    'minStock': 10,
    'bom': 'ເມັດກາເຟ 20g, ນ້ຳຮ້ອນ, แก้ว 16oz',
  },
];

class StockReportScreen extends StatefulWidget {
  const StockReportScreen({super.key});

  @override
  State<StockReportScreen> createState() => _StockReportScreenState();
}

class _StockReportScreenState extends State<StockReportScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      extendBody: true,
      body: Stack(
        children: [
          // -----------------------------------------------------------------
          // 1. ຊັ້ນລຸ່ມ: ເນື້ອຫາ TabBarView
          // -----------------------------------------------------------------
          Padding(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 130,
              bottom: 16,
              left: 16,
              right: 16,
            ),
            child: TabBarView(
              controller: _tabController,
              children: [
                // 🟢 ບ່ອນແກ້ໄຂທີ່ 1: ເອີ້ນໃຊ້ _buildFinishedGoodsTable() ໃຫ້ຖືກຕ້ອງ (ບໍ່ມີ string ຕໍ່ທ້າຍ)
                _buildFinishedGoodsTable(), 
                _buildStockTable('ວັດຖຸດິບ (Raw Materials)'),
                _buildStockTable('ບັນຈຸພັນ (Packaging)'),
              ],
            ),
          ),

          // -----------------------------------------------------------------
          // 2. ຊັ້ນເທິງ: Custom Header ແບບລອຍ (TabBar ຫຼັກ)
          // -----------------------------------------------------------------
          Positioned(
            top: MediaQuery.of(context).padding.top + 6,
            left: 16,
            right: 16,
            child: Container(
              height: 45,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(25),
              ),
              child: TabBar(
                controller: _tabController,
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  color: const Color.fromARGB(255, 81, 48, 46),
                  borderRadius: BorderRadius.circular(25),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.grey.shade700,
                tabs: const [
                  Tab(text: 'ສິນຄ້າສຳເລັດຮູບ'),
                  Tab(text: 'ວັດຖຸດິບ'),
                  Tab(text: 'ບັນຈຸພັນ'),
                ],
              ),
            ),
          ),

          // -----------------------------------------------------------------
          // 3. ປຸ່ມນຳເຂົ້າ, ຜູ້ສະໜອງ ແລະ ຊ່ອງຄົ້ນຫາ
          // -----------------------------------------------------------------
          Positioned(
            top: MediaQuery.of(context).padding.top + 72,
            left: 16,
            right: 16,
            child: Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const StockInScreen()),
                    );
                  },
                  icon: const Icon(Icons.add_shopping_cart, size: 16, color: Colors.white),
                  label: const Text('ນຳເຂົ້າສິນຄ້າ', style: TextStyle(color: Colors.white, fontSize: 12)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 81, 48, 46),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('ເປີດໜ້າຈັດການຜູ້ສະໜອງ')),
                    );
                  },
                  icon: const Icon(Icons.local_shipping_outlined, size: 16, color: Color.fromARGB(255, 81, 48, 46)),
                  label: const Text('ຜູ້ສະໜອງ', style: TextStyle(color: Color.fromARGB(255, 81, 48, 46), fontSize: 12)),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Color.fromARGB(255, 81, 48, 46)),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
                
                const Spacer(),

                SizedBox(
                  width: 250, // ປັບຂະໜາດຊ່ອງຄົ້ນຫາໃຫ້ພໍດີງາມ
                  height: 40,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade400, width: 1.2),
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (val) {
                        setState(() {
                          _searchQuery = val;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'ຄົ້ນຫາສິນຄ້າ',
                        hintStyle: const TextStyle(fontSize: 12, color: Colors.grey),
                        prefixIcon: const Icon(Icons.search, size: 18, color: Color.fromARGB(255, 81, 48, 46)),
                        suffixIcon: _searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear, color: Colors.grey, size: 16),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {
                                    _searchQuery = '';
                                  });
                                },
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ຕາຕະລາງສິນຄ້າສຳເລັດຮູບ (Finished Goods Table)
  Widget _buildFinishedGoodsTable() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade400, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'ສິນຄ້າສຳເລັດຮູບ (Finished Goods)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 81, 48, 46),
              ),
            ),
          ),
          const Divider(height: 1, thickness: 1),

          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minWidth: constraints.maxWidth),
                      child: DataTable(
                        headingRowColor: WidgetStateProperty.all(Colors.grey[100]),
                        dataRowHeight: 64,
                        columnSpacing: 20,
                        columns: const [
                          DataColumn(label: Text('ຊື່ສິນຄ້າ', style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('ຄົງເຫຼືອ', style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('ຕົ້ນທຶນ / ຂາຍ', style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('ສ່ວນປະກອບ (BOM)', style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('ສະຖານະ', style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('ຈັດການ', style: TextStyle(fontWeight: FontWeight.bold))),
                        ],
                        rows: finishedGoodsMockData.map((item) {
                          int stock = item['stock'];
                          int minStock = item['minStock'];
                          bool isLowStock = stock <= minStock;

                          return DataRow(
                            cells: [
                              DataCell(
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 14,
                                      backgroundColor: Colors.brown[100],
                                      child: const Icon(Icons.coffee, size: 14, color: Color.fromARGB(255, 81, 48, 46)),
                                    ),
                                    const SizedBox(width: 8),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                        Text('ໝວດ: ${item['category']}', style: const TextStyle(color: Colors.grey, fontSize: 11)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              DataCell(Text('${item['stock']} ${item['unit']}', style: const TextStyle(fontWeight: FontWeight.w500))),
                              DataCell(
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text('ຂາຍ: ${item['sellingPrice']}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green)),
                                    Text('ທຶນ: ${item['costPrice']}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                                  ],
                                ),
                              ),
                              DataCell(
                                SizedBox(
                                  width: 180,
                                  child: Text(
                                    item['bom'],
                                    style: const TextStyle(fontSize: 11, color: Colors.blueGrey),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                              DataCell(
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: isLowStock ? Colors.red[50] : Colors.green[50],
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    isLowStock ? 'ໃກ້ໝົດ (min: $minStock)' : 'ປົກກະຕິ',
                                    style: TextStyle(
                                      color: isLowStock ? Colors.red : Colors.green,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              DataCell(
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit, size: 18, color: Colors.blueGrey),
                                      onPressed: () {},
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete, size: 18, color: Colors.redAccent),
                                      onPressed: () {},
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // 🟢 ບ່ອນແກ້ໄຂທີ່ 2: ເພີ່ມ Widget ສຳລັບຕາຕະລາງອື່ນໆ (ວັດຖຸດິບ ແລະ ບັນຈຸພັນ) ເພື່ອບໍ່ໃຫ້ Error
  Widget _buildStockTable(String categoryName) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade400, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              categoryName,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 81, 48, 46),
              ),
            ),
          ),
          const Divider(height: 1, thickness: 1),
          Expanded(
            child: Center(
              child: Text('ກຳລັງພັດທະນາ: $categoryName', style: const TextStyle(color: Colors.grey)),
            ),
          ),
        ],
      ),
    );
  }
}