#include <stdio.h>
#include <stdlib.h>

int main(){

    int X = 300;
    int books = 500;
    int units;

    printf("Enter Units: ");
    scanf("%d", &units);

    int percent = units * X * 0.15;
    int tuition = (units * X) + percent + books;

    printf("Balance = %d", tuition);








    return 0;
}