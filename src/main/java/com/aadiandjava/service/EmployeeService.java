package com.aadiandjava.service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.aadiandjava.dto.EmployeeDto;
import com.aadiandjava.entity.Employee;
import com.aadiandjava.repository.EmployeeRepository;

@Service
public class EmployeeService
{
	@Autowired
	EmployeeRepository repository;
	
	public String saveEmployee(Employee employee)
	{
		
		repository.save(employee);
		
		return "Employee Saved Sucess";
	}
	
	public List<EmployeeDto> getAll()
	{
		List<Employee> employees=repository.findAll();
		
		List<EmployeeDto> dtoEmployees=new ArrayList<>();
		
		for(Employee employee:employees)
		{
			EmployeeDto dto=new EmployeeDto();
			
			BeanUtils.copyProperties(employee , dto);
			
			dto.setSkills(Arrays.toString(employee.getSkills()));
			
			dtoEmployees.add(dto);
		}
		
		return dtoEmployees;
	}
	
	public Employee getEmployeeById(int id)
	{
		Employee employee=null;
		Optional<Employee> op=repository.findById(id);
		if(op.isPresent())
		{
			 employee=op.get();
		}
		
		return employee;
	}
	
	public void deleteById(int id)
	{
		repository.deleteById(id);
	}

}
