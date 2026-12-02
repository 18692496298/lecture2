// types_demo.dart —— 变量声明、内置类型、字符串插值、空安全四件套

/// 变量声明：var 推断 vs 显式类型 vs final/const
void varAndTypeDemo() {
  print('=== 变量声明 ===');

  // var 推断
  var title = 'Dart语言基础一'; // String
  int year = 2026;              // 显式 int
  double score = 92.5;          // 显式 double

  // final：运行时定一次
  final now = DateTime.now();
  // const：编译期常量
  const pi = 3.14159;

  print('title=$title, year=$year, score=$score');
  print('now=$now');
  print('pi=$pi');

  // 字符串插值
  String name = 'hu';
  print('你好，$name，成绩${score + 5}'); // 你好，hu，成绩97.5
}

/// 空安全四件套演示
void nullSafetyDemo() {
  print('\n=== 空安全四件套 ===');

  // 演示用：可空变量默认就是 null，后续赋值为非 null
  String? nickname;

  // ?. 安全调用：null 则短路返回 null
  // ignore: dead_code
  final safeLen = nickname?.length;
  print('nickname?.length = $safeLen');

  // ?? 空默认：null 则取后者
  final withDefault = nickname ?? '未填写';
  print('nickname ?? 未填写 = $withDefault');

  // ! 空断言：断言非 null（运行时若仍为 null 则抛错）
  nickname = 'hu';
  // ignore: unnecessary_non_null_assertion
  final forcedLen = nickname!.length;
  print('nickname!.length = $forcedLen');

  // late 延迟初始化
  late String token;
  token = 'secret_token_123';
  print('token = $token');
}

/// num 族与运算符
void numDemo() {
  print('\n=== num 族与运算符 ===');
  print('7 / 2 = ${7 / 2}');   // 3.5 (double)
  print('7 ~/ 2 = ${7 ~/ 2}'); // 3 (整除)
  print('7 % 2 = ${7 % 2}');   // 1 (取余)
}
