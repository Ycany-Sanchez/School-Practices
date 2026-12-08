#include <stdio.h>

int Bloodtype(char type){
    if(type == 'A'){
    return 1000*2;
}
else if(type == 'B'){
        return 1000*3;
}
else if(type == 'C'){
        return 1000*4;
}
else if(type == 'D'){
        return 1000*5;
}
else{
    return 0;
}

}

int main(void){

char type;

printf("What blood type: ");
scanf(" %c", &type);

int value = Bloodtype(type);

printf("Blood value is %d", value);



return 0;
}