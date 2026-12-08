public class Person {
    private String name;
    private int age;
    private String role;

    public Person(String name, int age, String role) {
        this.name = name;
        this.age = age;
        this.role = role;
    }

    public Person(String name, int age) {
        this(name, age, "Citizen");
    }

    public Person(int age, String role) {
        this("Unknown", age, role);
    }

    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }
    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public void ageUp(){
        System.out.println("Age is up");
        setAge(getAge() + 1);
    }

    public void interact() {
         if(getRole().equals("Student")) {
            System.out.println("I am just a plain old student who likes to study");
        } else if (getRole().equals("Graduate")) {
             System.out.println("I have now graduated!");
        }else{
             System.out.println("I am just a " + getRole());
         }

    }

    @Override
    public String toString() {
        return name + " " + age + " " + role;
    }

}
