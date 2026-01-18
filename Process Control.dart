import 'dart:math';

void main(){
  //if 分支判断
  int A = 51;
  int B = Random().nextInt(10);

  if (A >= B){
    print ("A >= B is ${A>=B} \nA = $A  B = $B");
  }else{
    print ("A >= B is ${A>=B} \nA = $A  B = $B");
  }

  //if分支判断，多分支判断
  print("\n ------------------");
  if(B>90){
    print("B = $B \n Score is Prefect");
  }else if(B>60){
    print("B = $B \n Score is Pass");
  }else{
    print("B = $B \n Score is fail");
  }

  //三元运算符
  //条件表达式 ? 表达式1 : 表达式2
  //如果条件表达式为true，则返回表达式1，否则返回表达式2
  print("\n ------------------");  
  print(A < B?"A < B":"A >= B");

  //switch 分支判断
  print("\n ------------------");
  switch (B) {
    case 0:
      print("case 0");
      break;
    case 1:
      print("case 1");
      
      break;
    case 2:
      print("case 2");
      
      break;
    default:
      print("other");
  }

  //while 循环判断
  print("\n ------------------");
  int c = 0;
  while( c < 9){
    if(c==9){
      print("exit the current loop");
      break;//退出当前循环
    }
    if(c == 6){
      c++;
      print("skip the current iteration");
      continue;
    }
    c +=1;
    print("c is $c");
    //Future.delayed(Duration(milliseconds: 1000));
    //延迟使用方法需要学习 
  }
  
  //for 循环判断
  print("\n ------------------");
  for(int i = 0;i<11;i++){
    if(i==9){
      print("exit the current loop");
      break;//退出当前循环
    }
    if(i == 6){
      i++;
      print("skip the current iteration");
      continue;
    }
    print("i is $i");
  }

}