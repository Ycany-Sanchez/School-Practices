import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
        String action = "";

        while(!action.equalsIgnoreCase("exit")) {
            System.out.println("What app do you want to open? (Weather, Bank, Calculator, Exit)");
            action = input.nextLine().trim();

            if (action.equalsIgnoreCase("weather")) {
                App app = new App("Weather App");
                app.openApp();
            } else if (action.equalsIgnoreCase("bank")) {
                App app = new App("Bank Account");
                app.openApp();
            } else if(action.equalsIgnoreCase("Calculator")){
                App app = new App("Calculator");
                app.openApp();
            }else if(action.equalsIgnoreCase("exit")) {
                System.out.println("Goodbye!");
            }else{
                System.out.println("Invalid action");
            }
        }

    }
}
