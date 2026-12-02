// func_demo.dart —— 命名参数、required、默认值、箭头函数

/// 箭头函数：单表达式简写
int add(int a, int b) => a + b;

/// 多表达式用花括号
int addVerbose(int a, int b) {
  return a + b;
}

/// 命名参数示例：Flutter 风格
/// required 标记必填，未标 required 的可缺省或给默认值
void enroll({required String name, int age = 18, String? className}) {
  print('--- enroll ---');
  print('name: $name, age: $age, className: ${className ?? "未填写"}');
}

void runFuncDemo() {
  print('=== 函数与命名参数 ===');

  // 箭头函数调用
  print('add(3, 5) = ${add(3, 5)}'); // 8
  print('addVerbose(3, 5) = ${addVerbose(3, 5)}'); // 8

  // 命名参数调用：可按任意顺序、只传想传的
  enroll(name: '李华', className: '2班');           // 使用默认 age=18
  enroll(name: '张三', age: 20);                    // className 为 null
  enroll(name: '王五', age: 19, className: '1班');  // 全传
}
