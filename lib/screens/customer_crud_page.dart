import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/mini_mart_provider.dart';

class CustomerCrudPage extends StatefulWidget {
  const CustomerCrudPage({Key? key}) : super(key: key);

  @override
  State<CustomerCrudPage> createState() => _CustomerCrudPageState();
}

class _CustomerCrudPageState extends State<CustomerCrudPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _showForm(
    BuildContext context,
    MiniMartProvider provider,
    Customer? customer,
  ) {
    final isEdit = customer != null;
    if (isEdit) {
      _nameController.text = customer.name;
      _phoneController.text = customer.phone;
    } else {
      _nameController.clear();
      _phoneController.clear();
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isEdit ? "ແກ້ໄຂຂໍ້ມູນລູກຄ້າ" : "ເພີ່ມລູກຄ້າສະມາຊິກໃໝ່",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "ຊື່ ແລະ ນາມສະກຸນ"),
                validator: (v) => v!.trim().isEmpty ? "ກະລຸນາປ້ອນຊື່" : null,
              ),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: "ເບີໂທຕິດຕໍ່"),
                validator: (v) => v!.trim().isEmpty ? "ກະລຸນາປ້ອນເບີໂທ" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 45),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final c = Customer(
                      id: isEdit ? customer.id : DateTime.now().toString(),
                      name: _nameController.text,
                      phone: _phoneController.text,
                    );
                    provider.saveCustomer(c, isEdit);
                    Navigator.pop(context);
                  }
                },
                child: const Text("ບັນທຶກຂໍ້ມູນສະມາຊິກ"),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MiniMartProvider>(context);
    return Scaffold(
     
      body: ListView.builder(
        itemCount: provider.customers.length,
        itemBuilder: (context, i) {
          final c = provider.customers[i];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blueGrey[100],
              child: const Icon(Icons.person, color: Colors.blueGrey),
            ),
            title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("ເບີໂທ: ${c.phone}"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => _showForm(context, provider, c),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => provider.deleteCustomer(c.id),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}