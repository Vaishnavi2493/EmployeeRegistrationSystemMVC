<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee List</title>
<script type="text/javascript">

function deleteConfirm()
{
return confirm("Are You Sure!!Want To Delete it")
}
</script>

<style>

/* Reset */
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family: Arial, sans-serif;
}

body{
background: linear-gradient(120deg,#2c3e50,#4ca1af);
min-height:100vh;
}

/* Navbar */

.navbar{
background:#0f172a;
padding:15px 40px;
display:flex;
justify-content:space-between;
align-items:center;
color:white;
}

.logo{
font-size:22px;
font-weight:bold;
}

.nav-links a{
color:white;
text-decoration:none;
margin-left:25px;
}

.nav-links a:hover{
color:#38bdf8;
}

/* Container */

.container{
width:90%;
margin:auto;
margin-top:40px;
}

h2{
color:white;
text-align:center;
margin-bottom:20px;
}

/* Scrollable table wrapper - horizontal only */
.table-wrapper{
width:100%;
overflow-x:auto;       /* horizontal scroll */
overflow-y:hidden;     /* vertical scroll removed */
border-radius:8px;
background:white;
}

/* Table */
table{
width:100%;
border-collapse:collapse;
min-width:1000px;  /* horizontal scroll if table wider than container */
}

th, td{
border:1px solid #ccc;
padding:12px;
text-align:center;
}

th{
background:#0f172a;
color:white;
}

tr:nth-child(even){
background:#f2f2f2;
}

tr:hover{
background:#e5e7eb;
}

/* Action buttons fix */
.action-btns{
display:flex;
justify-content:center;
align-items:center;
gap:10px;
}

/* Update Button */
#update{
background-color:#3498db;
color:white;
text-decoration:none;
padding:5px 12px;
border-radius:20px;
font-size:14px;
}

#update:hover{
background-color:#2c80b4;
}

/* Delete Button */
#delete{
background-color:#e74c3c;
color:white;
text-decoration:none;
padding:5px 12px;
border-radius:20px;
font-size:14px;
}

#delete:hover{
background-color:#c0392b;
}

</style>

</head>

<body>

<div class="navbar">

<div class="logo">Employee System</div>

<div class="nav-links">
<a href="/">Home</a>
<a href="/enrollment-form">Add Employee</a>
<a href="/employee-list">View Employees</a>
<a href="/about">About</a>
</div>

</div>

<div class="container">

<h2>Employee List</h2>

<!-- Table wrapper with horizontal scroll only -->
<div class="table-wrapper">

<table>

<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Department</th>
<th>Gender</th>
<th>Skills</th>
<th>Salary</th>
<th>Address</th>
<th>MobileNo</th>
<th>Action</th>
</tr>

<c:forEach var="employee" items="${employees}">
<tr>
<td>${employee.id}</td>
<td>${employee.name}</td>
<td>${employee.email}</td>
<td>${employee.dep}</td>
<td>${employee.gender}</td>
<td>${employee.skills}</td>
<td>${employee.salary}</td>
<td>${employee.address}</td>
<td>${employee.mobileno}</td>
<td class="action-btns">
<a href="edit?id=${employee.id}" id="update">Update</a>
<a href="delete?id=${employee.id}" id="delete" onclick="return deleteConfirm()">Delete</a>
</td>
</tr>
</c:forEach>

<tr>
<c:if test="${employees==null or employees.isEmpty()}">
<td style='text-align:center colspan="10"'>No Employee found</td>
</c:if>
</tr>

</table>

</div> <!-- End table-wrapper -->

</div> <!-- End container -->

</body>
</html>