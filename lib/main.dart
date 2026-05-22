import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:split_bill_app/core/network/dio_client.dart';
import 'package:split_bill_app/features/auth/auth_binding.dart';
import 'package:split_bill_app/features/auth/login_page.dart';
import 'package:split_bill_app/features/receipt_scan/scanner_page.dart';
// import 'package:split_bill_app/features/split_bill/assign_item_page.dart';
// import 'package:split_bill_app/features/expense_group/expense_summary_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await Hive.openBox('settings');
  await Hive.openBox('receipts');

  runApp(const SplitBillApp());
}

class SplitBillApp extends StatelessWidget {
  const SplitBillApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'SplitBill AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: '/',
      initialBinding: AuthBinding(),
      getPages: [
        GetPage(name: '/', page: () => const LoginPage()),
        GetPage(name: '/scanner', page: () => const ScannerPage()),
        // GetPage(name: '/assign', page: () => const AssignItemPage()),
        // GetPage(name: '/summary', page: () => const ExpenseSummaryPage()),
      ],
    );
  }
}
