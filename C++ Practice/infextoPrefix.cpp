#include <string>
#include <iostream>
#include <cstdlib>

using namespace std;

#define MAX_SIZE 100

#ifndef STACK_H
#define STACK_H

#define MAX_SIZE 100

// Node/Stack struct
struct Stack {
    int value;       // Data stored in the node
    int top;         // Used only in the head node
    Stack* next;     // Pointer to the next node
};

// Stack operations
Stack* createEmptyStack();
bool isFull(Stack* stack);
bool isEmpty(Stack* stack);
void push(Stack* stack, int item);
int pop(Stack* stack);
int peek(Stack* stack);
void display(Stack* stack);

#endif // STACK_H


Stack* createEmptyStack() {
    Stack* stack = (Stack*)malloc(sizeof(Stack));
    stack->top = -1;
    return stack;
}

bool isFull(Stack* stack) {
    return stack->top == MAX_SIZE - 1;
}

bool isEmpty(Stack* stack) {
    return stack->top == -1;
}

void push(Stack* stack, int item) {
    if (!isFull(stack)) {
        Stack* nextNode = stack->next;
        Stack* newNode = (Stack*)malloc(sizeof(Stack));
        newNode->value = item;
        newNode->next = nextNode;
        stack->next = newNode;
        stack->top++;
    }
}

int pop(Stack* stack) {
    if (!isEmpty(stack)) {
        Stack* firstNode = stack->next;
        Stack* secondNode = firstNode->next;
        stack->next = secondNode;
        stack->top--;
        int poppedValue = firstNode->value;
        free(firstNode);    
        return poppedValue;
    }
    return 0;
}

int peek(Stack* stack) {
    return (!isEmpty(stack)) ? stack->next->value : 0;
}

void display(Stack* stack) {
    for (Stack* current = stack->next; current != NULL; current = current->next) {
        std::cout << current->value << std::endl;
    }
}

bool isOperator(char c) {
    return c == '+' || c == '-' || c == '*' || c == '/' || c == '%';
}


int main(void){

    Stack* stk = createEmptyStack();
    Stack* stkOp = createEmptyStack();
    string temp;

    getline(cin, temp);


    for(int i = 0; i <temp.size(); i++){
        if(temp[i] == ' '){
            continue;
        }
        if(isOperator(temp[i])){
            push(stkOp, temp[i]);
        }else{
            push(stk, temp[i]);
        }
    }
        
    vector<string> res;
    string last = "";

    
    while(!isEmpty(stk)){
            string temp = "";
            string a = string(1, char(pop(stk)));
            string b = string(1, char(pop(stk)));
            string op = string(1, char(pop(stkOp)));

            temp = ") " + a + " " + op + " " + b + " (";
            res.push_back(temp);
        }

        int i = 0;
        int flag = 0;
        while(!isEmpty(stkOp)){
            string op = string(1, char(pop(stkOp)));

            last += res[i] + op; 
            i++;
            flag = 1;
        }

        last += res[i];
        reverse(last.begin(), last.end());
    
        cout << last;







    /*
    getline(cin, temp);


    for(int i = 0; i < temp.size(); i++){

        if(isdigit(temp[i])){
            push(stk, temp[i] - '0');
        }
        else if(temp[i] == '+'){
            int a = pop(stk);
            int b = pop(stk);
            int c = a + b;
            push(stk, c);
        }else if(temp[i] == '-'){
            int a = pop(stk);
            int b = pop(stk);
            int c = b - a;
            push(stk, c);
        }else if(temp[i] == '*'){
            int a = pop(stk);
            int b = pop(stk);
            int c = a * b;
            push(stk, c);
        }else if(temp[i] == '/'){
            int a = pop(stk);
            int b = pop(stk);
            int c = b / a;
            if(a == 0){
                cout << "Error: Division by zero" << endl;
                return 1;
            }
        }



     
    }
    cout << peek(stk) << endl;

*/
/*



    string temp = "";
    cout << "Enter a string: ";
    getline(cin, temp);

    for(int i = 0; i < temp.size(); i++){
        if(isEmpty(stk)){
            push(stk, temp[i]);
            continue;
        }
        if(temp[i] == ')' && peek(stk) == '('){
            pop(stk);
            continue;
        }else if(temp[i] == '}' && peek(stk) == '{'){
            pop(stk);
            continue;
        }else if(temp[i] == ']' && peek(stk) == '['){
            pop(stk);
            continue;
        }else{
            push(stk, temp[i]);
        }

        
    }

    if(isEmpty(stk)){
        cout << "Balanced" << endl;
    }else{
        cout << "Not Balanced" << endl;
    }



*/
/* 1
    Stack* stk = createEmptyStack();

    string temp = "";
    cout << "Enter a string: ";
    getline(cin, temp);


    for(int i = 0; i < temp.size(); i++){
        push(stk, temp[i]);
    }


    for(int i = 0; i < temp.size(); i++){
        cout << char(pop(stk));
    }




*/


}