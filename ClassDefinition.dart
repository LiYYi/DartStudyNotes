 //类：一种自定义的数据类型，用于封装数据和方法
class Person{
  //属性：类的特征
  String ?name;
  int ?age;
  String ?gender;
  String ? _address;//属性名前加_，表示私有属性，只能在类的内部访问
  //构造函数：用于创建类的实例
  Person({this.name, this.age, this.gender, String? address}) : _address = address;//_address是私有属性，无法使用this._address赋值
  /*Person({String?name,int?age,String?gender}){
    this.name = name;
    this.age = age;
    this.gender = gender;
  }*/

  //命名构造函数：用于创建类的实例，根据指定的参数创建对象
  Person.fromMap(Map map){//使用map给类的属性赋值
    name = map["name"];
    age = map["age"];
    gender = map["gender"];
  }
  //方法：类的行为
  void showInfo(){
    print("name = $name, age = $age, gender = $gender, address = $_address");
    //判断属性是否为空
    if(name == null){
      print("name is null");
    }
    if(age == null){
      print("age is null");
    }
    if(gender == null){
      print("gender is null");
    }
    if(_address == null){
      print("address is null");
    }
  }
  //dart中没有析构函数

  void infoFunctionSelf()=>(print("this is infoFunctionSelf Function in Person Class"));
}
//new 关键字创建类的实例
void main(){
  //创建类并进行赋值初始化
  Person p1 = new Person();
  p1.name = "张三";
  p1.age = 18;
  //p1.gender = "男";
  p1._address = "123 Main St";//私有属性，只能在类声明所在文件内部访问
  p1.showInfo();

  //创建类并使用构造函数进行赋值初始化
  Person p2 = new Person(name:"john",age:10,gender:"male",address:"123 Main St");
  p2.showInfo();

  Map p3Map={"name":"Harry",'age':28,'gender':"female"};
  //创建类并使用命名构造函数进行初始化
  Person p3 = new Person();//.fromMap(p3Map);
  p3 = Person.fromMap(p3Map);
  p3.showInfo();
}
