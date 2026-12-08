#include <stdio.h>
#include <math.h>

void deconv(int temp, int base){
    
    int j = 0;
    int array[100];
  
    while(temp != 0){
    
        array[j] = temp % base;
        j++;
        temp = temp/base;
    }
    
    for(int i = j-1; i>=0; i--){
        printf("%d", array[i]);
    
}
}

void octconv(int temp, int conv, int basel){
      int j = 0;
    int rem;
    int array[100];
    
    while(temp != 0){
        
        rem = temp % 10;
        array[j] = rem * pow(basel, j);
        j++;
        temp = temp/10;
    }
    int sum = 0;
    
    for(int i = j-1; i>=0; i--){
        sum = array[i] + sum;
}
int base;
if(conv == 1){
    deconv(sum, 10);
}
else if(conv == 2){
    deconv(sum, 2);
    }
    else deconv(sum, 16);
}





int main(void){
    
    int conv;
    int type;
    
    
    printf("What number do you have? (1 DEC, 2 BIN, 3 OCT, 4 HEX): ");
    scanf("%d", &type);
    
    if(type > 4 || type < 0){
        printf("Invalid");
        return 0;
    }
    
    printf("Convert to what? (1 DEC, 2 BIN, 3 OCT, 4 HEX): ");
    scanf("%d", &conv);
    
    
    printf("Enter number to convert: ");
    
    int num;
        scanf("%d", &num);
        int temp = num;
        
    

    
 /*   else{
        char num[50];
        scanf("%s ", &num);
        
        for(int i = 0; i<50; i++){
            char
        }
        
    }
*/
    
    if(type == 1){
        if(conv == 1){
            printf("%d", num);
            return 0;
        }
        else if(conv == 2){
            deconv(temp, 2);
    }    
    else if(conv == 3){
         deconv(temp, 8);
    }
}
else if(type == 2){
    if(conv == 1){
        octconv(temp, conv, 2);
    }
    else if(conv == 2){
        printf("%d", num);
            return 0;
    }
    else if(conv == 3){
        octconv(temp, conv, 2);
    }
}
else if(type == 3){
    if(conv == 1){
       octconv(temp, conv, 8);
    }
    else if(conv == 2){
       octconv(temp, conv, 8);
    }
    else if(conv == 3){
        printf("%d", num);
        return 0;
    }
}

    
}
    
    