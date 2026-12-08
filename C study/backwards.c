    #include <stdio.h>
    #include <string.h>

    int main(void){

        char abc[100];

        printf("Enter a string to read backwards: ");
        scanf("%s", abc);

int length = strlen(abc);
        for(int n = length; n >= 0; n--){
            printf("%c", abc[n]);
        }




    }