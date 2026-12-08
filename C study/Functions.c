#include <stdio.h>

int Getnum1 () {
    int num1;
    printf("Enter num1: ");
    scanf("%d", &num1);
    return num1;
}

int Getnum2 (){

    int num2;
    printf("Enter num2: ");
    scanf("%d", &num2);
    return num2;
}

int sum (int num1, int num2){
    return num1 + num2;
}

int main(void){

    int num1 = Getnum1();
    int num2 = Getnum2();
    int sumofnum = sum(num1, num2);


    printf("The sum of %d and %d equals to %d", num1, num2, sumofnum);


}