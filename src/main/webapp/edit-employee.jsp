<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Enrollment</title>

<style>

/* Fix for spacing issues */
*{
box-sizing:border-box;
margin:0;
padding:0;
}

body{
    font-family: Arial, sans-serif;
    background: linear-gradient(120deg,#2c3e50,#4ca1af);
    min-height:100vh;
    width:100%;
}

/* Navbar */
.navbar{
    width:100%;
    background:#1b2631;
    padding:15px 20px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0px 3px 10px rgba(0,0,0,0.3);
}

.logo{
    color:white;
    font-size:20px;
    font-weight:bold;
}

.nav-links a{
    color:white;
    text-decoration:none;
    margin-left:20px;
    font-size:15px;
    transition:0.3s;
}

.nav-links a:hover{
    color:#4ca1af;
}

/* Center form properly */
.main{
    display:flex;
    justify-content:center;
    align-items:center;
    min-height:90vh;
}

.container{
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0px 5px 15px rgba(0,0,0,0.2);
    width:400px;
}

h2{
    text-align:center;
    margin-bottom:20px;
}

table{
    width:100%;
}

td{
    padding:8px;
}

input, select{
    width:100%;
    padding:8px;
    border:1px solid #ccc;
    border-radius:5px;
}

input[type="radio"],
input[type="checkbox"]{
    width:auto;
}

.submit-btn{
    width:100%;
    padding:10px;
    border:none;
    background:#66a6ff;
    color:white;
    font-size:16px;
    border-radius:5px;
    cursor:pointer;
    margin-top:10px;
}

.submit-btn:hover{
    background:#4d8df5;
}

</style>

</head>

<body>

<!-- Navbar -->
<div class="navbar">

<div class="logo">Employee System</div>

<div class="nav-links">
<a href="/">Home</a>
<a href="/enrollment-form">Add Employee</a>
<a href="/employee-list">View Employees</a>
<a href="/about">About</a>
</div>

</div>

<div class="main">

<div class="container">

<h5 style='color:green;text-align:center'>${msg}</h5>

<h2>Edit Employee Form</h2>

<form:form action="update" modelAttribute="employee" method="post">
<table>

<tr>
<td>Enter Id:</td>
<td><form:input path="id"/></td>
</tr>

<tr>
<td>Enter Name:</td>
<td><form:input path="name"/></td>
</tr>

<tr>
<td>Enter Email:</td>
<td><form:input path="email"/></td>
</tr>

<tr>
<td>Enter Department:</td>
<td>
<form:select path="dep">

<form:option value="HR">Human Resources</form:option>
<form:option value="IT">Information Technology</form:option>
<form:option value="Finance">Finance</form:option>
<form:option value="Marketing">Marketing</form:option>
<form:option value="Sales">Sales</form:option>
<form:option value="Administration">Administration</form:option>
<form:option value="Customer Support">Customer Support</form:option>
<form:option value="R&D">Research & Development</form:option>
<form:option value="Operations">Operations</form:option>
<form:option value="QA">Quality Assurance</form:option>

</form:select>
</td>
</tr>

<tr>
<td>Enter Gender:</td>
<td>
<form:radiobutton path="gender" value="Male"/> Male
<form:radiobutton path="gender" value="Female"/> Female
</td>
</tr>

<tr>
<td>Select Skills:</td>
<td>
<form:checkbox path="skills" value="Java"/> Java
<form:checkbox path="skills" value="SQL"/> SQL
<form:checkbox path="skills" value="Python"/> Python
<form:checkbox path="skills" value="HTML/CSS"/> HTML/CSS
<form:checkbox path="skills" value="JavaScript"/> JavaScript
</td>
</tr>

<tr>
<td>Enter Salary:</td>
<td><form:input path="salary"/></td>
</tr>

<tr>
<td>Enter Address:</td>
<td><form:input path="address"/></td>
</tr>

<tr>
<td>Enter Mobile No:</td>
<td><form:input path="mobileno"/></td>
</tr>

</table>

<input type="submit" value="Update Employee" >

</form:form>

</div>

</div>

</body>
</html>