void main(){
  //子类继承父类，重写父类方法实现多态
  payBase pB = new payBase();
  pB.payAmount = 1000;
  pB.pay();

  payBase pS = new paySalary();
  pS.payAmount = pB.payAmount/10;
  pS.pay();

  payBase pH = new payHourly();
  pH.payAmount = pS.payAmount/8;
  pH.pay();

  final p1 = new wizard("wind");//实例化巫师类,final表示常量,不能被修改
  p1.showInfo();
  p1.spell(p1.race,p1.attribute);//调用混入类的方法

  final p2 = new elf("elf","fire");//实例化精灵类,final表示常量,不能被修改
  p2.showInfo();
  p2.spell(p2.race,p2.attribute);//调用混入类的方法

}

//支付类：父类
class payBase{
  double payAmount = 0;
  void pay()=> print("payAmount = $payAmount");
}

//工资支付类：子类  
class paySalary extends payBase{
  @override
  void pay() {
    //super.pay();
    print("paySalary = $payAmount");
  }
}

//小时支付类：子类
class payHourly extends payBase{
  @override
  void pay()=> print("payHourly = $payAmount");
}

//抽象类：不能被实例化，只能被继承
abstract class People{
  String get race;//getter方法，子类必须实现
  String get attribute;
  //构造函数
  People();
  //抽象方法，只声明方法，不做实现
  void showInfo();
}

//巫师类：实现People类的抽象方法
class wizard with attack implements People{//混入attack类，实现spell方法
  @override
  String get race => "wizard";
  final String attribute;
  wizard(this.attribute);
  void showInfo(){
    print("wizard race = $race, attribute = $attribute");
  }
}

class elf with attack implements People {//混入attack类，实现spell方法
  @override
  final String race ;
  final String attribute;
  elf(this.race,this.attribute);
  void showInfo(){
    print("elf race = $race, attribute = $attribute");
  }
}

mixin attack{//混入类：可以在多个类中混入，实现代码的复用
  void spell(String race,String attribute) => print("$race casts $attribute spell!");
}