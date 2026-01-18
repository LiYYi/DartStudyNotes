void main () {
List StudentArray =["zhangsan","lisi","wangwu"];
print(StudentArray);

//.add方法在列表尾部增加一个值
StudentArray.add("New Student0");
print(StudentArray);

//.addAll方法在列表尾部增加一个数组
StudentArray.addAll(["New Student1","New Student2"]);
print(StudentArray);

//.remove方法删除列表中出现的第一个指定值
StudentArray.add("New Student0");
print(StudentArray);
StudentArray.remove("New Student0");
print(StudentArray);

//.removeLast方法删除列表中最后一个值
StudentArray.removeLast();
print(StudentArray);

//.removeRange方法删除列表中索引范围内的值，索引范围从0开始，左闭右开
StudentArray.removeRange(0,2);
print(StudentArray);

//.forEach方法遍历列表中的每个值
StudentArray.forEach((Item){
    int a = StudentArray.indexOf(Item);
  print("这是第${a+1}个学生，姓名是${Item}");
});

//.every方法返回列表中是否所有值都满足条件
print(StudentArray.every((item){
  return item.toString().startsWith("New");
}));

//.where方法返回列表中满足条件的值
print(StudentArray.where((Item){
  return Item.toString().startsWith("New");
}).toList());

//list 的属性
//.length方法返回列表的长度
print(StudentArray.length);

//.last方法返回列表的最后一个值
print(StudentArray.last);

//.first方法返回列表的第一个值
print(StudentArray.first);

//.isEmpty方法返回列表是否为空
print("列表是否为空：${StudentArray.isEmpty}");

}

