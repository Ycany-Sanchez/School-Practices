public class Cube extends Shapes {
    private double side;

    public Cube(double side) {
        super(side*side*6, side*side*side);
        this.side = side;
    }

    public double getSide() {
        return side;
    }
}
