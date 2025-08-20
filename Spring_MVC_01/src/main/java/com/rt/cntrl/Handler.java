package com.rt.cntrl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import com.rt.Dao.EmpDao;
import com.rt.entites.Employee;

@Controller
public class Handler {
	
	@Autowired
	EmpDao ed;
	@RequestMapping("/empInc")
	public String empIn() {
		
		return "empInc";
	}
	
	@RequestMapping("/home")
	public String home() {
		
		return "home";
	}
	
	
	
	@RequestMapping("/insert")
	public String insert() {
		
		return "insert";
	}
	@RequestMapping("/update")
	public String update() {
		
		return "update";
	}
	
	@RequestMapping("/delete")
	public String delete() {
		
		return "delete";
	}
	
	@RequestMapping("/select")
	public String select() {
		
		return "select";
	}
	
	@RequestMapping("/edit")
	public String edit() {
		
		return "edit";
	}
	
	@RequestMapping("/deleteUser")
	public String deleteUsd(Model m,@ModelAttribute Employee e) {
		
		Employee emp=ed.getUser(e);
		m.addAttribute("data", emp);
		
		return "delete";
	}
	@RequestMapping("/getUser")
	public String profl(Model m,@ModelAttribute Employee e) {
		
		Employee emp=ed.getUser(e);
		m.addAttribute("data", emp);
		m.addAttribute("allData", ed.selectAll());
		return "profile";
	}
}
