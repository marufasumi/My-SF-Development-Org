public class Customer {
   //Instance/memebr variables
    private String name;
    private String email;
    private Integer age;
    
    // Getter method for name
    public String getName() {
        return this.name;
    }

    // Setter method for name
    public void setName(String name) {
        this.name = name;
    }

    // Getter method for email
    public String getEmail() {
        return this.email;
    }

    // Setter method for email
    public void setEmail(String email) {
        this.email = email;
    }
    
     // Getter method for age
    public Integer getAge() {
        return this.age;
    }

    // Setter method for age
    public void setAge(Integer age) {
        this.age = age;
    }

    // Method to display customer details
    public void displayCustomerDetails() {
        System.debug('Name: ' + this.name + ', Email: ' + this.email + ', Age: ' + this.age);
    }


}