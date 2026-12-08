import java.util.Scanner;
public class BankAccount extends App {
    Scanner input = new Scanner(System.in);
    private int money;


    public BankAccount() {
        super("Bank Account");
        money = 0;
        action();
    }

    public void action() {
        String action = "";

        while(!action.equalsIgnoreCase("Exit")) {
            System.out.println("What do you want to do? (Deposit, Withdraw, Check, Exit)" );
            action = input.nextLine();

            if(action.equalsIgnoreCase("Deposit")) {
                deposit(changeMoney("Deposit"));
            }else if(action.equalsIgnoreCase("Withdraw")) {
                withdraw(changeMoney("Withdraw"));
            }else if(action.equalsIgnoreCase("Check")) {
                System.out.println("The balance of your bank account is : " + getMoney());
            }else if(action.equalsIgnoreCase("Exit")) {
                System.out.println("Thank you for using our Bank Account");
            }else{
                System.out.println("Invalid input");
            }
        }

    }

    private int changeMoney(String action){

        System.out.println("How much do you want to " + action + "?");
        String str = input.nextLine().trim();

        int num = Integer.parseInt(str);

        return num;

    }

    public void deposit(int num){
        setMoney(money + num);
        System.out.println("Deposited " + num +" Successfully");
    }

    public void withdraw(int num){
        if(num > getMoney()){
            System.out.println("Insufficient funds");
            return;
        }

        setMoney(money - num);
        System.out.println("Withdraw " + num +" Successfully");
    }

    public int getMoney(){
        return money;
    }

    private void setMoney(int money){
        this.money = money;
    }


}
