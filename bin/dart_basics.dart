import 'package:dart_basics/types_demo.dart';
import 'package:dart_basics/func_demo.dart';
import 'package:dart_basics/flow_demo.dart';

void main(List<String> arguments) {
  print('========== dart_basics 运行开始 ==========\n');

  // 1. types_demo
  varAndTypeDemo();
  nullSafetyDemo();
  numDemo();

  // 2. func_demo
  print('');
  runFuncDemo();

  // 3. flow_demo
  print('');
  runFlowDemo();

  print('\n========== dart_basics 运行结束 ==========');
}
