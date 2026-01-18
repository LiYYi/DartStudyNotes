void main(){
    //dynamic类型可以存储任意类型的数据
    //dynamic运行时可自由改变类型，无编译检查，方法和属性可以随意调用
    dynamic testDynamic = 10;
    print(testDynamic);
    print("testDynamic runtimeType is ${testDynamic.runtimeType}");

    testDynamic = "Hello Flutter";
    print("\n$testDynamic");
    print("testDynamic runtimeType is ${testDynamic.runtimeType}");

    testDynamic = [10,20,30];
    print("\n$testDynamic");
    print("testDynamic runtimeType is ${testDynamic.runtimeType}");

    //list类型没有startwith方法，dynamic类型可以调用，运行时才会报错
    testDynamic.startsWith("H");
}