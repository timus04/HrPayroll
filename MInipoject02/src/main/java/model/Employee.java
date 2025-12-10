package model;

import javax.persistence.*;

@Entity
@Table(name="employees")
public class Employee {
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY)
    private int id;
    private String name;
    @Column(unique=true)
    private String email;
    private String phone;

    @ManyToOne(fetch=FetchType.EAGER)
    @JoinColumn(name="department_id")
    private Department department;

    private Double salary;

    public Employee() {}
    public Employee(String name, String email, String phone, Department department, Double salary){
        this.name=name; this.email=email; this.phone=phone; this.department=department; this.salary=salary;
    }
    // getters & setters...
    public int getId(){ return id; } public void setId(int id){ this.id=id; }
    public String getName(){ return name; } public void setName(String name){ this.name=name; }
    public String getEmail(){ return email; } public void setEmail(String email){ this.email=email; }
    public String getPhone(){ return phone; } public void setPhone(String phone){ this.phone=phone; }
    public Department getDepartment(){ return department; } public void setDepartment(Department department){ this.department=department; }
    public Double getSalary(){ return salary; } public void setSalary(Double salary){ this.salary=salary; }
	public Employee(int id, String name, String email, String phone, Department department, Double salary) {
		super();
		this.id = id;
		this.name = name;
		this.email = email;
		this.phone = phone;
		this.department = department;
		this.salary = salary;
	}
	@Override
	public String toString() {
		return "Employee [id=" + id + ", name=" + name + ", email=" + email + ", phone=" + phone + ", department="
				+ department + ", salary=" + salary + "]";
	}
    
    
    
}
