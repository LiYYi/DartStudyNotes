void main(){
  print(newAdd(10.1,9.8));
  NoReturnValue();
  print(NotypeFunction());
  print("\n ----CombineString Function----");
  print(CombineString(CombineString("这是一个","大"),"工程","，计划一个月完成"));
  print("\n ----ShowFunctionInfo Function----");
  showFunctionInfo("Blank",age:18,gender:"man");
  print("\n ----anonymousFunction Function----");
  anonymousFunctiontest(testFunction);
  print("\n ----testArrowFunction Function----");
  testArrowFunction(10);
}

//有返回值的函数
num newAdd(num a , num b){
  return (a+b);
}

//无返回值类型函数 使用void类型
void NoReturnValue(){
  print("无返回值函数");
}

//函数类型省略，默认推断为dynamic
NotypeFunction(){
  return "十年";
}
//可选位置参数：[]内参数为可选位置参数，根据顺序传入参数
String CombineString(String a,[String ? b,String ? c = "c"]){
  return  a+(b??"")+(c??"");
}

//可选命名参数：{}内参数为可选命名参数，根据参数名传入参数
void showFunctionInfo(String name,{int? age,String? gender}){
  print("ShowFunctionInfo \n name:$name \n age:$age \n gender:$gender");
}

//匿名函数：没有函数名的函数，通常用于作为参数传递
//var anonymousFunction = (int a,int b) => a+b;
Function testFunction = (){
  print("this is anonymousFunction ");
};

void anonymousFunctiontest(Function callback){
  callback();
}

//箭头函数：一种更简洁的函数定义方式，使用=>符号定义函数体
//=> 符号左侧为参数列表，右侧为函数体，相当于return
var testArrowFunction = (int a) => print("this is testArrowFunction parameter = $a");
