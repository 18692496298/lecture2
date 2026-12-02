// flow_demo.dart —— gradeOf 分级器、for-in 循环

/// 成绩分级器
/// 边界处理：100 仍为"优"，60 为"中"，0 为"不及格"
String gradeOf(int score) {
  if (score >= 90) return '优';
  if (score >= 80) return '良';
  if (score >= 60) return '中';
  return '不及格';
}

/// 扩展版成绩分级器：处理非法输入
/// 非法输入（<0 或 >100 或非数字）返回提示字符串
String gradeOfExtended(dynamic score) {
  if (score is! int) return '错误：请输入整数';
  if (score < 0 || score > 100) return '错误：成绩应在 0-100 之间';

  if (score >= 90) return '优';
  if (score >= 80) return '良';
  if (score >= 60) return '中';
  return '不及格';
}

void runFlowDemo() {
  print('=== 控制流 ===');

  // gradeOf 基本用法
  List<int> scores = [95, 85, 70, 55, 100, 60, 0];
  for (final score in scores) {
    final g = gradeOf(score);
    print('  score=$score → $g');
  }

  // for-in + 字符串插值
  print('\nfor-in 循环示例：');
  for (final i in [1, 2, 3]) {
    print('  第$i题');
  }

  // 扩展版 gradeOf —— 边界与非法输入
  print('\n=== gradeOfExtended 边界与非法输入 ===');
  final testCases = [100, 90, 60, 0, -1, 101, 'abc'];
  for (final tc in testCases) {
    print('  input=$tc → ${gradeOfExtended(tc)}');
  }
}
