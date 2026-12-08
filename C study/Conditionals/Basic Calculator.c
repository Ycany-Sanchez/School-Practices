#include <stdio.h>
#include <stdlib.h>

int main() {
  double num1;
  double num2;
  char op;

  printf("Put a number: ");
  scanf("%lf", &num1);
  printf("Put a operator: ");
  scanf(" %c", &op);
  printf("Put a number: ");
  scanf("%lf", &num2);


if (op == '+') {
  printf("Answer is  %lf", num1 + num2);
}
 else if (op == '-') {
  printf("Answer is  %lf", num1 - num2);
}
  else if (op == '*') {
  printf("Answer is  %lf", num1 * num2);
}
  else if (op == '/') {
  printf("Answer is %lf", num1 / num2);
}
 else {
  printf("Error");
}
 
 


    return 0;
}
