package com.rt.cntrl;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.rt.Dao.EmpDao;
import com.rt.entites.Employee;
import com.rt.service.EmployeeService;

@Controller
public class EmployeeHandler {
	
	@Autowired
	EmpDao ed;
	
	@Autowired
	EmployeeService es;
	
	@RequestMapping("/empIn")
	public String empInc(Model m,@RequestParam("id") int id,@RequestParam("empInce") int salary) {
		boolean isTrue=es.updateInc(id,salary);
		if(isTrue) {
			m.addAttribute("data", "Updated Successsfully..");
		}
		else{
			m.addAttribute("data", "unable to update..");
		}
		
		return "redirect:selectAll";
	}
	
	
	@RequestMapping("/addUser")
	public String addUser(Model m,@ModelAttribute Employee e,HttpSession hs) {
		String username=(String) hs.getAttribute("username");
		boolean isAdd=es.addEmployee(e,username);
		if(isAdd) {
			m.addAttribute("data", e);
			m.addAttribute("sMsg", "Employee Added Successfully...");
		}
		else {
			m.addAttribute("eMsg", "Unable to add record...");
			return "insert";
		}
		return "display";
		
	}
	@RequestMapping("/updateUser")
	public String updateUser(Model m,@ModelAttribute Employee e) {
		boolean isUpdate=ed.updateUser(e);
		if(isUpdate) {
			m.addAttribute("sMsg", "Employee update Successfully...");
		}
		else {
			m.addAttribute("eMsg", "Unable to update record...");
			return "update";
		}
		return "update";
		
	}
	@RequestMapping("/deleteUsery")
	public String deleteUser(Model m,@ModelAttribute Employee e) {
		boolean isDelete=ed.deleteUser(e);
		if(isDelete) {
			m.addAttribute("sMsg", "Employee deleted Successfully...");
		}
		else {
			m.addAttribute("eMsg", "Unable to delete record...");
			return "delete";
		}
		return "delete";
		
	}
	
	@RequestMapping("/selectUser")
	public String selectUser(Model m,@ModelAttribute Employee e) {
		Employee emp=ed.getUser(e);
		m.addAttribute("data", emp);
		return "display";
		
	}
	@RequestMapping("/selectAll")
	public String selectAll(Model m,@ModelAttribute Employee e) {
		List<Employee> emp=ed.selectAll();
		m.addAttribute("data", emp);
		return "selectAll";
	}
	
	@RequestMapping("/editAll")
	public String editAll(Model m,@ModelAttribute Employee e) {
		
		Employee emp=ed.getUser(e);
		m.addAttribute("data", emp);
		return "edit";
		
	}
	@RequestMapping("/editUser")
	public String editUser(Model m,@ModelAttribute Employee e) {
		ed.updateUser(e);
		return "redirect:selectAll";
	}
	
	@RequestMapping("/deleteUsere")
	public String deleteUsere(Model m,@ModelAttribute Employee e) {
		ed.deleteUser(e);
		return "redirect:selectAll";
	}
	
	@RequestMapping("/profile")
    public String listAll(Model m) {
        List<Employee> all = es.selectAll();
        m.addAttribute("allData", all);
        return "profile";
    }
	
	@RequestMapping("/addUserF")
	public String addUserF(Model m, @ModelAttribute Employee e, String username) {
	    boolean isAdd = es.addEmployee(e, username);
	    if (isAdd) {
	        // Pass username to the next page
	        m.addAttribute("username", username);
	        return "userPassword";
	    } else {
	        m.addAttribute("eMsg", "Unable to register...");
	        return "newRegistration";
	    }
	}
	@RequestMapping("/userP")
    public String userP(HttpSession hs,Model m,@RequestParam("userName") String username,@RequestParam("password") String password) {
		boolean isTrue=es.userP(username, password);
		if(isTrue) {
			hs.invalidate();
			return "redirect:/login";
		}
		else {
			return "userPassword";
		}
    }
}
