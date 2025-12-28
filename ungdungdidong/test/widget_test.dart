import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:app_hello/main.dart'; // Đổi 'app_hello' thành tên project của bạn

void main() {
  testWidgets('Đăng nhập chuyển sang Trang chủ', (WidgetTester tester) async {
    // Build ứng dụng
    await tester.pumpWidget(MyApp());

    // Kiểm tra màn hình đăng nhập xuất hiện
    expect(find.text('Đăng nhập'), findsOneWidget); // Tiêu đề
    expect(find.byType(TextField), findsNWidgets(2)); // Email + Password

    // Nhập email và mật khẩu
    await tester.enterText(find.byType(TextField).first, 'user@example.com');
    await tester.enterText(find.byType(TextField).last, '123456');

    // Nhấn nút Đăng nhập (dùng Key)
    final loginButton = find.byKey(Key('login_button'));
    expect(loginButton, findsOneWidget);
    await tester.tap(loginButton);

    await tester.pumpAndSettle(); // Chờ navigation hoàn tất

    // Kiểm tra màn hình Trang chủ xuất hiện
    expect(find.text('Trang chủ'), findsOneWidget);
    expect(find.text('Bạn bè'), findsOneWidget);
    expect(find.text('Hồ sơ cá nhân'), findsOneWidget);
  });

  testWidgets('Danh sách bạn bè hiển thị đúng', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Chuyển đến Trang chủ
    await tester.enterText(find.byType(TextField).first, 'user@example.com');
    await tester.enterText(find.byType(TextField).last, '123456');
    await tester.tap(find.byKey(Key('login_button')));
    await tester.pumpAndSettle();

    // Nhấn vào nút "Bạn bè"
    await tester.tap(find.text('Bạn bè'));
    await tester.pumpAndSettle();

    // Kiểm tra tên một số bạn bè xuất hiện
    expect(find.text('Sophea'), findsOneWidget);
    expect(find.text('Rith'), findsOneWidget);
  });
}
