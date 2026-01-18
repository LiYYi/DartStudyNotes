void main (){
// 泛型集合：约束集合中储存的元素类型，只能存储指定类型的元素
List<int> list = [1, 2, 3, 4, 5];
for (int i = 0; i < list.length; i++) {
  print(list[i]);
}

Map<int,String> map = {};
map.addAll({1:"tank",2:"flight",3:"ship"});
for(int i = 0; i< map.length ; i++){
  print("mapkey = ${map.keys.elementAt(i)}, mapvalue = ${map.values.elementAt(i)}");
}

print (printGenericIntro<String> ("generic function used study"));//泛型方法的调用

GenericClass GC1 = new GenericClass<String>("Generic Class 1st");//泛型类的调用
GC1.GenericClassPrint();
}

//泛型方法：可以在不同类型的参数上进行操作，提高代码的复用性
//泛型方法的定义：在方法名前添加<T>，表示该方法可以操作不同类型的参数f
//泛型方法的调用：在调用方法时，指定具体的类型参数
T printGenericIntro<T> (T value){
  return (value);
}

//泛型类：可以在不同类型的参数上进行操作，提高代码的复用性
//泛型类的定义：在类名后添加<T>，表示该类可以操作不同类型的参数
//泛型类的调用：在创建类的实例时，指定具体的类型参数
class GenericClass<T>{
  T ?text;//T表示泛型，根据调用时指定的类型参数，自动替换为具体的类型
  GenericClass(this.text);//构造函数
  GenericClassPrint(){
    print(text);
  }
}
