public class Main {
    public static void main(String[] args) {
        Cube cube = new Cube(3);
        Sphere sphere = new Sphere(10.123);

        System.out.printf("Area: %.3f, Volume: %.3f, Sides: %.3f\n", cube.getArea(),  cube.getVolume(), cube.getSide());
        System.out.printf("Area: %.3f, Volume: %.3f, Radius: %.3f\n", sphere.getArea(), sphere.getVolume(), sphere.getRadius());

    }
}