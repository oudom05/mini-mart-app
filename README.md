1. 🚀 Entry Point
        lib/main.dart

        ໜ້າທີ່: ຟາຍຫຼັກສຳລັບເລີ່ມຕົ້ນການແລ່ນແອັບ (Entry Point), ຕັ້ງຄ່າ Root Widget, ປະກາດໃຊ້ ChangeNotifierProvider ເພື່ອເຊື່ອມຕໍ່ State Management (MiniMartProvider) ກັບທົ່ວທັງແອັບ.

2. 🎨 Constants (ຄ່າຄົງທີ່)
        lib/constants/app_colors.dart

        ໜ້າທີ່: ເກັບຄ່າສີຫຼັກຂອງແອັບ (App Colors) ເຊັ່ນ: ສີຕີມ (Primary Color) ເພື່ອໃຫ້ທຸກໜ້າເອີ້ນໃຊ້ງານໄດ້ສະດວກ ແລະ ມີໂທນສີດຽວກັນ.

3. 📦 Models (ໂຄງສ້າງຂໍ້ມູນ)
lib/models/models.dart

        ໜ້າທີ່: ເກັບຄາລາສ (Classes) ຫຼັກຂອງລະບົບ ໄດ້ແກ່:

        Product: ໂຄງສ້າງຂໍ້ມູນສິນຄ້າ (ຊື່, ລາຄາ, ໝວດໝູ່, ແລະ hasOptions ສຳລັບກຳນົດ Pop-up ຄວາມຫວານ).

        CartItem: ໂຄງສ້າງຂໍ້ມູນສິນຄ້າໃນຕະກ້າ (ລວມຈຳນວນ).

        Customer: ໂຄງສ້າງຂໍ້ມູນລູກຄ້າ/ສະມາຊິກ (ຊື່, ເບີໂທ, แต້ມສະສົມ).

        User: ໂຄງສ້າງຂໍ້ມູນຜູ້ໃຊ້ງານລະບົບ (ລວມເຖິງສິດ Role ເຊັ່ນ admin ຫຼື staff).

4. 🧠 Providers (ການຈັດການ State ແລະ ຕາຈິກຂອງແອັບ)
        lib/providers/mini_mart_provider.dart

        ໜ້າທີ່: ຕົວສະໝອງກາງຂອງແອັບ (State Management ດ້ວຍ Provider) ເຮັດໜ້າທີ່ເກັບລາຍການສິນຄ້າ, ຈັດການຕະກ້າສິນຄ້າ (ເພີ່ມ, ລຸດ, ຄິດໄລ່ຍອດລວມ), ຈັດການລູກຄ້າ/ສະສົມແຕ້ມ, ຈັດການໝວດໝູ່, ບັນທຶກປະຫວັດການຂາຍ ແລະ ກວດສອບສິດ User Role.

5. 🛠️ Services (ລະບົບການເຮັດວຽກພິເສດ)
        lib/services/receipt_service.dart

        ໜ້າທີ່: ຈັດການກ່ຽວກັບການສະແດງຕົວຢ່າງໃບບິນ (Receipt Preview) ແລະ ລະບົບພິມໃບບິນຂາຍສິນຄ້າໃຫ້ລູກຄ້າ.

6. screens
    - customer_crud_page.dart

        ໜ້າທີ່: ໜ້າຟອມສຳລັບເພີ່ມ ຫຼື ແກ້ໄຂຂໍ້ມູນລູກຄ້າ / ສະມາຊິກ (ເຊັ່ນ: ຊື່, ເບີໂທລະສັບ, ແລະ ການຈັດການແຕ้มສະສົມ).

    - customer_management_screen.dart

        ໜ້າທີ່: ໜ້າຈັດການລາຍຊື່ລູກຄ້າທັງໝົດໃນລະບົບ (ສະແດງລາຍຊື່, ຄົ້ນຫາລູກຄ້າ, ພ້ອມປຸ່ມເພີ່ມ, ແກ້ໄຂ ແລະ ລົບຂໍ້ມູນລູກຄ້າ).

    - login_screen.dart

        ໜ້າທີ່: ໜ້າເຂົ້າສູ່ລະບົບ (Login Screen) ສຳລັບກວດສອບສິດຜູ້ໃຊ້ງານ (Role ເຊັ່ນ Admin ຫຼື Staff) ກ່ອນເຂົ້ານຳໃຊ້ແອັບ.

    - main_dashboard.dart

        ໜ້າທີ່: ໜ້າ POS ຂາຍສິນຄ້າຫຼັກ (ສະແດງໝວດໝູ່, ລາຍການສິນຄ້າ, ຕະກ້າສິນຄ້າ, Pop-up ເລືອກຄວາມຫວານເຄື່ອງດື່ມ ແລະ Pop-up ຊຳລະເງິນ).

    - main_tab_layout.dart

        ໜ້າທີ່: ໜ້າໂຄງສ້າງການຈັດວາງ Tab ຫຼັກຂອງແອັບ (Navigation Layout) ເຮັດໜ້າທີ່ສະຫຼັບໜ້າຈໍຕ่างໆ ຕາມສິດຂອງ User (admin ເຫັນທຸກເມນູ, staff ເຫັນສະເພາະໜ້າ POS).

    - product_crud_page.dart

        ໜ້າທີ່: ໜ້າຟອມສຳລັບເພີ່ມ ຫຼື ແກ້ໄຂຂໍ້ມູນສິນຄ້າ (ຊື່, ລາຄາ, ໝວດໝູ່, ແລະ ປຸ່ມ Switch ເປີດ-ປິດ Pop-up ຄວາມຫວານ).

    - product_management_screen.dart

        ໜ້າທີ່: ໜ້າຈັດການສິນຄ້າຫຼັງບ້ານສຳລັບ Admin (ຄົ້ນຫາສິນຄ້າ, ກັ່ນຕອງຕາມໝວດໝູ່, ຈັດການໝວດໝູ່, ແລະ ຄວບຄຸມລາຍການສິນຄ້າທັງໝົດ).

    - receipt_page.dart

        ໜ້າທີ່: ໜ້າສະແດງຕົວຢ່າງໃບບິນ (Receipt Preview) ແລະ ຈັດການລະບົບພິມໃບບິນຫຼັງຈາກຊຳລະເງິນສຳເລັດ.
    - sales_report_screen.dart ເ
        ໜ້າທີ່ເປ: ໜ້າລາຍງານຍອດຂາຍ ແລະ ປະຫວັດການຂາຍ (Sales Report & Transaction History Screen)
7. widgets

    - category_pie_chart.dart - ສະແດງກຣາບວົງມົມ 
    - (Pie Chart) ບອກສັດສ່ວນຍອດຂາຍແຍກຕາມໝວດໝູ່ສິນຄ້າ.

    - navigation_drawer.dart - ເປັນແຖບເມນູນຳທາ (Sidebar / Drawer) ຂອງແອັບ.

    - product_card.dart - ສະແດງກ່ອງບັດສິນຄ້າ (Product Card) ສຳລັບສະແດງລາຍການສິນຄ້າຕ່າງໆ.

    - product_line_chart.dart - ສະແດງກຣາບເສັ້ນ (Line Chart) ຕິດຕາມແນວໂນ້ມຍອດຂາຍສິນຄ້າ.



  github ເພີ່ມໄຟລ໌ໃໝ່ ແລ້ວຕ້ອງການອັບເດດຂຶ້ນ GitHub ໃຫ້ໃຊ້ 3 ຄຳສັ່ງນີ້ເປັນປະຈຳ:
            git add . (ເລືອກໄຟລ໌ທັງໝົດທີ່ມີການປ່ຽນແປງ)

            git commit -m "ຂໍ້ຄວາມອະທິບາຍ" (ບັນທຶກການປ່ຽນແປງ ພ້ອມຂຽນໝາຍເຫດໄວ້)

            git push (ສົ່ງໂຄດຂຶ້ນໄປ ບົນ GitHub)