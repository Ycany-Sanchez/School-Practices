#include <stdio.h>
#include <stdlib.h>

double cube(double num) {

  printf("Enter a number: ");
  scanf("%lf", &num);
  return num * num * num ;
  
}
int main ()
{

printf("The answer is = %lf", cube(5));

    return 0;
}
