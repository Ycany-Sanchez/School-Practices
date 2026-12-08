#include <stdio.h>
#include <stdlib.h>


int main(){
//Make x = y
//Make y = x
int x = 0;
int y = 0;

printf("Enter values for x: ");
scanf("%d", &x);

printf("Enter values for y: ");
scanf("%d", &y);

x = x * y;
y = x / y;
x = x / y;

printf("x = %d, y = %d", x, y);

    return 0;
}