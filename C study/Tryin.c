#include <stdio.h>

int main(){
    int c, n;
    printf("Enter number: ");
    scanf("%d", &n);

for(int i = 1; n >= i; i++){
    c += i;
}

printf("%d\n", c);
return 0;
}
/*
    while(n >= i){

        printf("%d\n", i);
        i++;
    }

    */