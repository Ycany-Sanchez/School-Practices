public class App {
    private String name;

    public App(String name) {
        this.name = name;
    }

    public void openApp(){
        System.out.println(name + " is opening");

        if(name.equalsIgnoreCase("Weather app")){
            WeatherApp weatherApp = new WeatherApp();
            System.out.println(weatherApp);
        }else if(name.equalsIgnoreCase("Bank Account")){
            BankAccount bankAccount = new BankAccount();
        }else if(name.equalsIgnoreCase("Calculator")){
            Calculator calculator = new Calculator();
        }
    }
}