public class Sphere extends Shapes{
    private double radius;

    public Sphere(double radius) {
        super(4 * Math.PI * radius * radius,(4.0 / 3.0) * Math.PI * Math.pow(radius, 3));
        this.radius = radius;
    }


    public double getRadius() {
        return radius;
    }


}
