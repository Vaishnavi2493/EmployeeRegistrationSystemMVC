<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Management System</title>

<style>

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
background:#1b2631;
color:white;
padding:15px 30px;
display:flex;
justify-content:space-between;
align-items:center;
}

.logo{
font-size:20px;
font-weight:bold;
}

.nav-links a{
color:white;
text-decoration:none;
margin-left:20px;
font-size:15px;
}

.nav-links a:hover{
color:#4ca1af;
}

/* Home Content */

.main{
display:flex;
justify-content:center;
align-items:center;
height:80vh;
text-align:center;
color:white;
}

.box{
background:rgba(255,255,255,0.1);
padding:40px;
border-radius:10px;
backdrop-filter:blur(5px);
}

.box h1{
margin-bottom:15px;
}

.btn{
display:inline-block;
margin-top:20px;
padding:10px 20px;
background:#66a6ff;
color:white;
text-decoration:none;
border-radius:5px;
}

.btn:hover{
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
<a href="#">About</a>

</div>

</div>

<!-- Home Content -->

<div class="main">

<div class="box">

<h1>Welcome to Employee Management System</h1>

<p>Manage your employees easily with this system.</p>

<a href="/enrollment-form" class="btn">Add Employee</a>
<a href="/employee-list" class="btn">View Employees</a>

</div>

</div>

</body>
</html>