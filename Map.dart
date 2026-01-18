void main(){
    Map testMap ={
        "a":1,
        "b":"二",
        "c":3,
    };
    print(testMap);
    print(testMap["a"]);
    testMap["a"]=10;
    print(testMap["a"]);

    //forEach循环获取Map中的键值对
    testMap.forEach((key,value){
        print("$key : $value");
    });

    //addAll方法添加键值对
    testMap.addAll({"d":4,"e":5});
    print("--------testMap after .addAll--------");
    testMap.forEach((key,value){
        print("$key : $value");
    });

    //containsKey方法判断Map中是否包含指定的键
    print("In TestMap Contain 'e' is ${testMap.containsKey('e')} ");

    //remove方法删除指定键的键值对
    testMap.remove("b");
    print("--------Removed \"b\" from testMap--------");
    testMap.forEach((key,value){
        print("$key : $value");
    });

    //clear方法清空Map中的所有键值对
    testMap.clear();
    print("------Cleared TestMap---------");
    print("TestMap is Empty : ${testMap.isEmpty}");
    }
