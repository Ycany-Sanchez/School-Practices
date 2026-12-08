import java.util.Scanner;

public class WeatherApp extends App{
    Scanner input = new Scanner(System.in);
    private String weather;
    private int temperature;

   public WeatherApp() {
       super("Weather App");
       setTemperature();
       setWeather();
   }

    public void setTemperature() {
        System.out.println("What is the temperature right now?");

        temperature = input.nextInt();
    }


    public void setWeather() {
       if(getTemperature() >= 29){
           weather = "Sunny";
       }else if (getTemperature() >= 26){
           weather = "Cloudy";
       }else{
           weather = "Rainy";
       }
   }

   public String getWeather() {
       return weather;
   }

    public int getTemperature() {
        return temperature;
    }

    public String toString() {
        return "The weather is: " + getWeather() + " and it is " + getTemperature() + "C";
    }
}
