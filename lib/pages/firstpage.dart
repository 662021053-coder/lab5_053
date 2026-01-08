import 'package:flutter/material.dart';
import 'package:lab5_053/utils/foods.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  String? groupfood;
  List<String> selectedItems = [];
  late List<Food> foods;

  List<String> dropdownItems = ['ที่ร้าน', 'กลับบ้าน', 'เดลิเวอรี่'];
  String _selectedTypeBuy = 'ที่ร้าน'; // ต้องอยู่ใน list

  @override
  void initState() {
    super.initState();
    foods = Food.getFood(); // เรียกแบบ static
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Radio + Checkbox + Dropdown')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Radio เลือกได้ 1 อย่าง",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              RadioListTile<String>(
                value: "pizza",
                groupValue: groupfood,
                title: const Text("พิซซ่า"),
                onChanged: (value) => setState(() => groupfood = value),
              ),
              RadioListTile<String>(
                value: "shabu",
                groupValue: groupfood,
                title: const Text("ชาบู"),
                onChanged: (value) => setState(() => groupfood = value),
              ),
              RadioListTile<String>(
                value: "steak",
                groupValue: groupfood,
                title: const Text("สเต็ก"),
                onChanged: (value) => setState(() => groupfood = value),
              ),
              RadioListTile<String>(
                value: "salad",
                groupValue: groupfood,
                title: const Text("สลัด"),
                onChanged: (value) => setState(() => groupfood = value),
              ),
              RadioListTile<String>(
                value: "sandwich",
                groupValue: groupfood,
                title: const Text("แซนวิช"),
                onChanged: (value) => setState(() => groupfood = value),
              ),

              const SizedBox(height: 8),
              Text(
                "Radio เลือก: ${groupfood ?? '-'}",
                style: const TextStyle(fontSize: 20, color: Colors.indigo),
              ),

              const Divider(height: 24),

              const Text(
                "Checkbox เลือกได้หลายอย่าง",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              ...createCheckbox(),

              const SizedBox(height: 8),
              Text(
                "Checkbox เลือก: ${selectedItems.isEmpty ? '-' : selectedItems.join(', ')}",
              ),

              const Divider(height: 24),

              const Text(
                "Dropdown เลือกประเภทการซื้อ",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              DropdownButton<String>(
                value: _selectedTypeBuy,
                items: dropdownItems.map((val) {
                  return DropdownMenuItem<String>(
                    value: val,
                    child: Text(val),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    _selectedTypeBuy = value;
                  });
                },
              ),

              const SizedBox(height: 8),
              Text("ประเภทการซื้อ: $_selectedTypeBuy"),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> createCheckbox() {
    List<Widget> myfoods = [];
    for (Food food in foods) {
      myfoods.add(
        CheckboxListTile(
          title: Text(food.engName),
          subtitle: Text(food.thaName),
          secondary: Text("ราคา ${food.price} บาท"),
          value: food.checked,
          onChanged: (bool? value) {
            setState(() {
              food.checked = value ?? false;

              if (food.checked) {
                if (!selectedItems.contains(food.engName)) {
                  selectedItems.add(food.engName);
                }
              } else {
                selectedItems.remove(food.engName);
              }
            });
          },
        ),
      );
    }
    return myfoods;
  }
}
