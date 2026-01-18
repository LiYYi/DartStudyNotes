void main(){
//?可空类型
String? username = null;//?表示该变量可以被赋空值

//?.安全访问
print("variable username length is : ${username?.length}");//当username不为空是返回长度，为空是返回null

//!.非空断言
username ="Blank";
print("variable username length is : ${username!.length}");//主观保证username非空，保证程序正常运行，不在此处检查username变量状态，如果username为空运行时报错。

//??空合并
username =null;
print("username is ${username??"用户名不存在"}");

}