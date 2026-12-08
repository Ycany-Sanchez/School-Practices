public class Shapes {
    private double area;
    private double volume;

    public Shapes(double area, double volume) {
        this.area = area;
        this.volume = volume;
    }

    public void setArea(double area) {
        this.area = area;
    }

    public void setVolume(double volume) {
        this.volume = volume;
    }

    public double getArea() {
        return area;
    }

    public double getVolume() {
        return volume;
    }
}
