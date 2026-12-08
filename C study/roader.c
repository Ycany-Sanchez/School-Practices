#include <stdio.h>

char distance(int x);

int main(void){
    int num1;
scanf("%d", &num1);

if(distance(num1) == 'c'){
printf("Concrete");
}

else if (distance(num1) == 'm'){
    printf("Mud");
}

else if (distance(num1) == 's'){
    printf("Sand");
}

else if (distance(num1) == 'a'){
    printf("Asphalt");
}
else{
    printf("Invalid");
}


}

char distance(int x){
    if(x>=0){
    if(x>170){
        x = x % 170;
    
    if (x<=38){
        return 'c';
    }
    else if (x<=93){
        return 'm';
    }
    else if (x<=124){
        return 's';
    }
    else if (x<=170){
        return 'a';
    }
    else{
     return 'X';   
    }
    }

    else{
        if (x<=38){
        return 'c';
    }
    else if (x<=93){
        return 'm';
    }
    else if (x<=124){
        return 's';
    }
    else if (x<=170){
        return 'a';
    }
    else{
     return 'X';   
    }
    }
    }
    else{
        return 'X';
    }
}
