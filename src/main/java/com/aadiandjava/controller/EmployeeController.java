package com.aadiandjava.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.aadiandjava.dto.EmployeeDto;
import com.aadiandjava.entity.Employee;
import com.aadiandjava.service.EmployeeService;

@Controller
public class EmployeeController 
{
	@Autowired
	EmployeeService service;
	
	@GetMapping({"/enrollment-form"})
public String enrollmentform(Model model)
{
		Employee e1=new Employee();
		model.addAttribute("employee",e1);
		
	return "employee-enrollment-form";
}
	@GetMapping("/employee-list")
	public String getAllEmployee(Model model)
	{
		
		List<EmployeeDto> employees = service.getAll();
		model.addAttribute("employees", employees);
		
		return "employee-list";
	}
	
	@PostMapping("/save")
	public String saveEmployee(Employee employee, Model model)
	{
	    service.saveEmployee(employee);

	    model.addAttribute("msg","Employee Enrollment Successfully");

	    model.addAttribute("employee", new Employee()); // form reset sathi

	    return "employee-enrollment-form";
	}
	
	@GetMapping("/")
	public String homePage()
	{
	    return "home";
	}
	
	@GetMapping("/edit")
	public String editForm(@RequestParam int id,Model model)
	{
		Employee employee=service.getEmployeeById(id);
//		Employee e1=new Employee();
		model.addAttribute("employee", employee);
		return "edit-employee";
	}
	
	@PostMapping("/update")
	public String updateEmployee(Employee employee,Model model)
	{
		service.saveEmployee(employee);
		
		List<EmployeeDto> employees = service.getAll();
		model.addAttribute("employees", employees);
		model.addAttribute("msg","Updated Sucessfully");
		
		return "employee-list";
	}
	
	@GetMapping("/delete")
	public String delete(@RequestParam int id,Model model)
	{
		service.deleteById(id);
		List<EmployeeDto> employees = service.getAll();
		model.addAttribute("employees", employees);
		
		return "employee-list";
	}
	
	
				
	}
