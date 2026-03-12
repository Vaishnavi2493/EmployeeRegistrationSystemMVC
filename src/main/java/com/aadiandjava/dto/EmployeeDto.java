package com.aadiandjava.dto;

import jakarta.persistence.Column;
import lombok.Data;

@Data
public class EmployeeDto
{
private Integer id;
	
	private String name;
	
	private String email;
	
	private String dep;
	
	private String gender;
	
	private String skills;
	
	private String salary;
	
	private String address;
	
	private String mobileno;
	
	

}
