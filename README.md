# ☕ Coffee POS System - Project Structure

## 📁 lib/ Overview

### 1. `main.dart`
* **ໜ້າທີ່:** ຟາຍເລີ່ມຕົ້ນຂອງແອັບ (Entry Point)
* **ຄວາມສໍາຄັນ:** ໃຊ້ Setup Provider (`MiniMartProvider`) ແລະ ເປີດ App ດ້ວຍ `MainTabLayout`

---

### 2. 📁 `screens/` (ໜ້າຈໍທັງໝົດ)
* **`main_tab_layout.dart`**: ໜ້າ TabBar ຫຼັກດ້ານເທິງ ທີ່ໃຊ້ສັບປ່ຽນ 4 ເມນູ.
* **`main_dashboard.dart`**: ໜ້າ POS ຂາຍກາເຟ (ມີລາຍການສິນຄ້າ + ຕະລາງຄິດເງິນ).
* **`product_management_screen.dart`**: ໜ້າຈັດການສິນຄ້າ (ລາຍການສິນຄ້າ, ເພີ່ມ, ແກ້ໄຂ, ລົບ).
* **`product_crud_page.dart`**: ຟອມຈັດການສິນຄ້າ (Product Form).
* **`customer_crud_page.dart`**: ຟອມຈັດການລູກຄ້າ (Customer Form).

---

### 3. 📁 `providers/` (State Management)
* **`mini_mart_provider.dart`**: ຟາຍເກັບ/ຈັດການຂໍ້ມູນກາງ ເຊັ່ນ ຂໍ້ມູນລູກຄ້າ ແລະ ສິນຄ້າ.

---

### 4. 📁 `constants/` (ຄ່າຄົງທີ່)
* **`app_colors.dart`**: ຟາຍເກັບສີຫຼັກຂອງແອັບ (ເຊັ່ນ: ສີນ້ຳຕານກາເຟ `AppColors.primary`).

---

### 5. 📁 `models/` (ໂຄງສ້າງຂໍ້ມູນ)
* **`models.dart`**: ເກັບ Class ຂໍ້ມູນ ເຊັ່ນ `Product`, `Customer`.