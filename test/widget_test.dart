import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hihihi/main.dart';

void main() {
  testWidgets('첫 화면은 장소 검색 화면이다', (tester) async {
    dotenv.testLoad(
      fileInput: 'NAVER_CLIENT_ID=a\nNAVER_CLIENT_SECRET=b\nVWORLD_API_KEY=c',
    );
    await tester.pumpWidget(const MyApp());

    expect(find.text('장소 검색'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('검색 결과가 없습니다.'), findsOneWidget);
  });
}
