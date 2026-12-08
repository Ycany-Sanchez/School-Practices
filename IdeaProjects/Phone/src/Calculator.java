import java.util.Scanner;

public class Calculator extends App {

    Scanner input = new Scanner(System.in);

    public Calculator(){
        super("Calculator");
        doActions();
    }

    public void doActions(){

        boolean choice = true;
        while(choice){

            System.out.println("Enter first number: ");
            double num1 = input.nextDouble();

            System.out.println("Enter operation (+, -, *, /, ^): ");
            char op = input.next().charAt(0);

            System.out.println("Enter second number: ");
            double num2 = input.nextDouble();

            double res = calculate(op, num1, num2);
            System.out.printf("Result: %.2f\n", res );


            System.out.println("Continue using the app? y/n: ");
            choice =  input.next().charAt(0) == 'y';

        }

    }

    public double calculate(char operator, double num1, double num2){

        switch (operator){
            case '+': return num1 + num2;
            case '-': return num1 - num2;
            case '*': return num1 * num2;
            case '^': return Math.pow(num1, num2);
            case '/':
                if(num2 == 0){
                    System.out.println("Division by zero");
                    return 0;
                }
                return num1 / num2;
            default:
                System.out.println(operator + " is not a valid operation");
                return 0;
        }
    }
}
