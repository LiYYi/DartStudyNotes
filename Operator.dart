void main(){
  //运算符
  int a = 10;
  int b = 20;
  int c = a+b;
  print("a + b  is $c");

  //减法
  int d = a-b;
  print("a - b  is $d");

  //乘法
  int e = a*b;
  print("a * b  is $e");

  //除法
  double f = a/b;//注意：除法结果为double类型
  print("a / b  is $f");

  //取余
  int g = a%b;
  print("a % b  is $g");

  //整除
  int h = a~/3;
  print("a ~/ 3 is $h");//整除，返回商的整数部分，向下取整

  //赋值运算符
  double aa = 100;
  double bb= 20;

  aa += bb;
  print("aa += bb is $aa");
  aa -= bb;
  print("aa -= bb is $aa");
  aa *= bb;
  print("aa *= bb is $aa");
  aa /= bb;//注意：除法结果为double类型
  print("aa /= bb is $aa");

  //比较运算符
  //注意：比较运算符的结果为bool类型
  print("a == b is ${a==b}");
  print("a != b is ${a!=b}");
  print("a > b is ${a>b}");
  print("a < b is ${a<b}");
  print("a >= b is ${a>=b}");
  print("a <= b is ${a<=b}");

  //逻辑运算符
  //注意：逻辑运算符的结果为bool类型
  print("a > 0 && b > 0 is ${a >0 && b > 0}");//逻辑与运算符，当a和b都大于0时为true
  print("a > 0 || b > 0 is ${a >0 || b > 0}");//逻辑或运算符，当a和b有一个大于0时为true
  print("!(a > 0) is ${!(a > 0)}");//逻辑非运算符，当a大于0时为false
}