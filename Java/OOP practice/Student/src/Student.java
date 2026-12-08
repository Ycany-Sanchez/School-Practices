public class Student extends Person{

    public Student(String name, int age, String role) {
        super(name, age, "Student");
    }

    public Student(String name, int age) {
        super(name, age, "Student");
    }

    public Student(int age) {
        super("Unknown", age, "Student");
    }
    public Student(int age, String role) {
        super("Unknown", age, "Student");
    }


}
