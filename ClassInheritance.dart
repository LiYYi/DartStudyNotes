import './ClassDefinition.dart';
void main(){
  Person Parents = new Person(name:"David",age:18,gender:"male",address:"XILI Street");
  Parents.showInfo();
  Parents.infoFunctionSelf();
  NewPerson NewP = new NewPerson(newname:"jenny",newage:16,newgender:"female",newaddress: "XILI street",nationality: "America");
  NewP.showInfo();
  NewP.infoFunctionSelf();
}

//子类：一种特殊的类，继承自父类,子类可以继承父类的属性和方法
class NewPerson extends Person{
  String ? nationality;
  NewPerson({String? newname, int? newage, String? newgender, String? newaddress, this.nationality})
      : super(name: newname, age: newage, gender: newgender, address: newaddress);//super()调用父类的构造函数
  void showInfo(){
    print("name=$name,age=$age,gender=$gender,nationality=$nationality");
  }
  @override
  void infoFunctionSelf(){
    print("在子类中调用父类方法");
    super.infoFunctionSelf();
    print("this is infoFunctionSelf Function in NewPerson Class");
  }
}