#include <stdio.h>
#include <stdlib.h>

int main() {
  char nameF [100];
    char nameL [100];
  int age;
  char color [100];
 
  printf("Who are you thinking: ");
  scanf("%s %s", nameF, nameL);

  printf("How old are they?: ");
  scanf("%d", &age);

   printf("what is their favorite color: ");
  scanf("%s", color);
printf("The person you like is %s %s and their age is %d and their favorite color is %s" ,nameF, nameL, age, color);

    return 0;
}

