package com.rt.cntrl;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.rt.entites.Employee;
import com.rt.service.EmployeeService;

@Controller
public class LoginCntrl {
	
	
	@Autowired
	EmployeeService es;
	
	@RequestMapping("/")
	public String login() {
	    return "login";
	}

	
	@RequestMapping("/login_user")
	public String login_user(HttpSession hs, Model m,@RequestParam("username") String username,@RequestParam("password") String password) {
		
		int rs=es.login_user(username, password);
		if(rs>=1) {
			hs.setAttribute("user", username);
			String loggedUser=(String) hs.getAttribute("user");
			m.addAttribute("loggedUser", loggedUser);
			List<Employee> data=es.selectAllP(loggedUser);
			m.addAttribute("data", data);
			
			if(loggedUser.equals("admin")) {
				return "home";
			}
			
			return "selectAll";
		}
		else {
			m.addAttribute("eMsg", "wrong credential..");
			return "login";
		}
	}
	
	@RequestMapping("/logout")
	public String logout(HttpSession hs, Model m) {
			hs.invalidate();
			return "redirect:/";
	}
	
	@RequestMapping("/insertF")
	public String insertF() {
			
			return "newRegistration";
	}
}
