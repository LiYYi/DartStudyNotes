//异步编程：在执行耗时操作时，不会阻塞程序的其他部分，提高程序的响应性
import 'dart:async';

void main(){
  //Future 使用.then接受future 的执行结果
  Future F = Future((){
    return "Hello Asynchronous";
  });

  //async 和 await函数测试
  asyncFunctionTest1();

  asyncFunctionTest2();

  //Future 的链式调用
  F.then((value) {
    print(value);
    //return Future(()=>'task1');
    return "$value+task1";
  }).then((value) {
     print(value);
     return"$value +task2";
  }).then((value){
    print(value);
    return"$value+task3";
  }).then((value){
    print(value);
    //throw Exception("one Error");
  }).catchError((e){
    print (e);
  });

  

  //Future通过 throw Exception() 抛出错误
  Future F2 = Future((){
    //throw Exception();
  });

  F2.then((value){
    print(value);
  });//因抛出错误，所以.then执行报错
  F2.catchError((error){
    print("throw Error");
  });//抛出错误后通过catchError获取错误结果

  

  print("start");
  Future.delayed(Duration(seconds: 2),(){
  print("end");
  }); 
}


//async和await的使用函数
void asyncFunctionTest1 ()async{
  
  await Future((){
    print ("test start");
    Future.delayed(Duration(seconds:5));
    print("Delayed End");
  });
}

void asyncFunctionTest2() async{
  try{
    await Future((){
        print("Try is loading-----");
        throw Exception("error");
    });
  }catch(e){
    //try内出现异常
    print("asyncFunctionTest2 $e");
  }
  
}