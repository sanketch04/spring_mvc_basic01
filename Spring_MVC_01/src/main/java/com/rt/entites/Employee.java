package com.rt.entites;

public class Employee {
    private int id;
    private String name;
    private int salary;
    private String username;

    public Employee() {}

    public Employee(int id, String name, int salary, String username) {
        this.id = id;
        this.name = name;
        this.salary = salary;
        this.username = username;
    }

    // Getters & Setters
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }

    public int getSalary() {
        return salary;
    }
    public void setSalary(int salary) {
        this.salary = salary;
    }

    public String getUsername() {
        return username;   
    }
    public void setUsername(String username) {
        this.username = username;  
    }
}
