#include <stdio.h>

int main(void){

int num1, num2, num3;

printf("Input 3 numbers: ");

scanf("%d %d %d", &num1, &num2, &num3);

if(num1 > num2 && num1>num3){
        printf("%d is maximum", num1);
    }


else if(num2 > num1 && num2>num3){
        printf("%d is maximum", num2);
    }


else if(num3 > num2 && num3 > num1){
        printf("%d is maximum", num3);
    }

else{

    printf("numbers are equal");
}

}
