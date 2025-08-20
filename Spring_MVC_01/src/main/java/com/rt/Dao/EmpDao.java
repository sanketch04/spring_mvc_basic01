package com.rt.Dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestParam;

import com.rt.entites.Employee;

@Repository
public class EmpDao {
	
	@Autowired
	JdbcTemplate jdbcTemplet;
	
	public boolean addUser(Employee e, String username) {
		int rs;
		try {
			Object args[]= {e.getId(),e.getName(),e.getSalary(),username};
			
			rs=jdbcTemplet.update("insert into employee (id,name,salary,username) values(?,?,?,?)",args);
			if(rs>=1) {
				return true;
			}else {
				return false;
			}
		} catch (Exception e1) {
			e1.printStackTrace();
		}
		return false;
	}
	
	public boolean updateUser(Employee e) {
		int rs;
		try {
			Object args[]= {e.getName(),e.getSalary(),e.getId()};
			
			rs=jdbcTemplet.update("update employee set name=?,salary=? where id=?",args);
			if(rs>=1) {
				return true;
			}else {
				return false;
			}
		} catch (Exception e1) {
			e1.printStackTrace();
		}
		return false;
	}
	
	public boolean updateToId(Employee e) {
		int rs;
		try {
			Object args[]= {e.getSalary(),e.getId()};
			
			rs=jdbcTemplet.update("update employee set salary=? where id=?",args);
			if(rs>=1) {
				return true;
			}else {
				return false;
			}
		} catch (Exception e1) {
			e1.printStackTrace();
		}
		return false;
	}
	
	public boolean deleteUser(Employee e) {
		int rs;
		try {
			Object args[]= {e.getId()};
			
			rs=jdbcTemplet.update("delete from employee where id=?",args);
			if(rs>=1) {
				return true;
			}else {
				return false;
			}
			
		} catch (Exception e1) {
			e1.printStackTrace();
		}
		return false;
	}
	
	public Employee getUser(Employee e) {
		Employee employee=null;
		try {
			
			
			Object args[]= {e.getId()};
			
			 employee=jdbcTemplet.queryForObject("select * from employee where id=?", args,new org.springframework.jdbc.core.RowMapper<Employee>() {

				@Override
				public Employee mapRow(ResultSet rs, int rowNum) throws SQLException {
					Employee e=new Employee();
					e.setId(rs.getInt("id"));
					e.setName(rs.getString("name"));
					e.setSalary(rs.getInt("salary"));
					return e;
				}

			 });
			 
			 return employee;
		} catch (Exception e1) {
			e1.printStackTrace();
		}
		return null;
	}
	
	public List<Employee> selectAll() {

		List<Employee> list=null;
		try {
			
			
			 list=jdbcTemplet.query("select * from employee",new org.springframework.jdbc.core.RowMapper<Employee>() {

				public Employee mapRow(ResultSet rs, int rowNum) throws SQLException {
					Employee e=new Employee();
					e.setId(rs.getInt("id"));
					e.setName(rs.getString("name"));
					e.setSalary(rs.getInt("salary"));
					return e;
				}
			 });
			 
			} catch (Exception e2) {
				
			e2.printStackTrace();
			
			}
		return list;
}
	
	public Integer login(String username,String password) {
		
		Integer rs=0;
		try {
			Object args[]= {username,password};
			
			 rs=jdbcTemplet.queryForObject("select count(*) from login where username=? and password=?", args,new org.springframework.jdbc.core.RowMapper<Integer>() {

				@Override
				public Integer mapRow(ResultSet rs, int rowNum) throws SQLException {
					int count=rs.getInt(1);
					return count;
				}

			 });
			 
			 return rs;
		} catch (Exception e1) {
			e1.printStackTrace();
		}
		return rs;
	}
	
	public List<Employee> selectAllP(String username) {

		List<Employee> list=null;
		try {
			
			Object args[]= {username};
			
			 list=jdbcTemplet.query("select * from employee where username=?",args,new org.springframework.jdbc.core.RowMapper<Employee>() {

				public Employee mapRow(ResultSet rs, int rowNum) throws SQLException {
					Employee e=new Employee();
					e.setId(rs.getInt("id"));
					e.setName(rs.getString("name"));
					e.setSalary(rs.getInt("salary"));
					return e;
				}
			 });
			 
			} catch (Exception e2) {
				
			e2.printStackTrace();
			
			}
		return list;
	}
	
	public boolean addEmployeeF(Employee e) {
	    try {
	        Object args[] = { e.getName(), e.getSalary(), e.getUsername() };
	        int rs = jdbcTemplet.update(
	            "insert into employee (name,salary,username) values(?,?,?)", args);
	        return rs >= 1;
	    } catch (Exception ex) {
	        ex.printStackTrace();
	        return false;
	    }
	}

	
	//for username PAssword
	public boolean userP(String username,String password) {
		int rs;
		try {
			Object args[]= {username,password};
			
			rs=jdbcTemplet.update("insert into login (username,password) values(?,?)",args);
			if(rs>=1) {
				return true;
			}else {
				return false;
			}
		} catch (Exception e1) {
			e1.printStackTrace();
		}
		return false;
	}
}
