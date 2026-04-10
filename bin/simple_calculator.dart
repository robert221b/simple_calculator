import "dart:io";
int add(int a,int b){
  return a+b;
}
int sub(int a,int b){
  return a-b;
}
int mul(int a,int b){
  return  a*b;
}
double div(int a,int b){
  if(b!=0){
    return (a/b);
  }
  else{
    return 0;
  }
  }
void main(){
  int x,y;
  String op;
  String? input;
  print("___SIMPLE CALCULATOR____");
  do{
  stdout.write("ENTER THE FIRST NUMBER : ");
  x=int.parse(stdin.readLineSync()!);
  stdout.write("ENTER THE OPERATOR (+,-,*,/): ");
  op=stdin.readLineSync()!;
  stdout.write("ENTER THE SECOND NUMBER : ");
  y=int.parse(stdin.readLineSync()!);
  switch(op){
    case '+': int sum =add( x,  y);
              print("SUM IS :$sum");
              break;
    case '-': int diff =sub( x,  y);
              print("DIFFERENCE IS :$diff");
              break;   
    case '*': int pro =mul( x,  y);
              print("PRODUCT IS :$pro");
              break;    
     case '/': double que =div( x,  y);
                if(que == 0){
                  print("Divided by zero is not possible");
                }else{ print("QUOTIENT IS :$que");}
              break;    
    default :print("Invalid operator.. Try again!");
             
                }
    print("DO you want to continue (Y/N)");
    input=stdin.readLineSync()!;
  }while(input=='Y'||input =='y');
    
}
