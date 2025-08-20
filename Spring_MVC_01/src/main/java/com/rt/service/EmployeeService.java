package com.rt.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.rt.Dao.EmpDao;
import com.rt.entites.Employee;

@Service
public class EmployeeService {
	
	@Autowired
	EmpDao ed;
	
	public int login_user(String username,String password) {
		return ed.login(username, password);
	}
	
	public boolean updateInc(int id,int salary) {
		
		Employee temp=new Employee();
		

		temp.setId(id);
		
		int sal=temp.getSalary();
		if (sal > 5000) {
		    sal += 50;
		} else if (sal > 2000) {
		    sal += 100;
		} else if (sal < 1000) {
		    sal += 500;
		} else {
		    sal += 30;
		}

		temp.setSalary(salary);

		System.out.println("Updating ID: " + temp.getId() + " with Salary: " + temp.getSalary());

		boolean isTrue=ed.updateToId(temp);
		if(isTrue) {
			return true;
		}
		return false;
	}
	
	public List<Employee> selectAll(){
		
		return ed.selectAll();
	}
	
	
	public List<Employee> selectAllP(String username){
		
		return ed.selectAllP(username);
	}
	
	public Employee getUserById(Employee e) {
	    return ed.getUser(e); 
	}
	
		
	public boolean addEmployee(Employee emp,String username) {
		
		    return ed.addUser(emp,username);

	}
	public boolean addEmployeeF(Employee emp) {
		
	    return ed.addEmployeeF(emp);

}
public boolean userP(String username,String password) {
		
	    return ed.userP(username,password);

}
	
	
	
}
