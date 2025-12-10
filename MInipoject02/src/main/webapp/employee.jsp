<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="dao.EmployeeDAO" %>
<%@ page import="model.Employee" %>
<%@ page import="model.User" %>

<%
    // Logged-in user session check
    User u = (User)session.getAttribute("user");
    if(u == null){
        response.sendRedirect("login.jsp");
        return;
    }

    // Fetch employee linked with user email
    Employee emp = new EmployeeDAO().findByEmail(u.getEmail());
%>

<!DOCTYPE html>
<html>
<head>
<title>My Profile</title>
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>
body{
    margin:0; 
    font-family:'Segoe UI'; 
    background:#E9ECF3;
}
.navbar{
    background:#0B1E39; 
    color:white; 
    padding:18px 25px;
    font-size:26px; 
    display:flex; 
    justify-content:space-between;
}
.sidebar{
    width:240px; 
    background:#12263A; 
    height:100vh;
    position:fixed; 
    left:0; 
    top:60px; 
    padding-top:20px;
}
.sidebar a{
    display:flex; 
    align-items:center; 
    padding:14px 20px;
    gap:10px; 
    color:#d7dde5; 
    text-decoration:none;
}
.sidebar a:hover{
    background:#0ABFBC; 
    color:white;
}
.main{
    margin-left:260px; 
    padding:40px;
}
.card{
    background:white; 
    padding:25px; 
    border-radius:12px; 
    box-shadow:0 4px 14px rgba(0,0,0,0.1);
}
</style>

</head>
<body>

<div class="navbar">My Profile</div>

<div class="sidebar">
    <a href="userHome.jsp"><span class="material-icons">dashboard</span> Dashboard</a>
    <a href="employee.jsp"><span class="material-icons">person</span> My Profile</a>
    <a href="department.jsp"><span class="material-icons">groups</span> My Department</a>
    <a href="salary.jsp"><span class="material-icons">payments</span> My Salary</a>
    <a href="leave.jsp"><span class="material-icons">calendar_month</span> Apply Leave</a>
</div>

<div class="main">
    <h2>Employee Details</h2>

    <div class="card">
        <% if(emp != null){ %>
            <p><b>Name:</b> <%= emp.getName() %></p>
            <p><b>Email:</b> <%= emp.getEmail() %></p>
            <p><b>Phone:</b> <%= emp.getPhone() %></p>
            <p><b>Department:</b> <%= emp.getDepartment()!=null ? emp.getDepartment().getName() : "-" %></p>
            <p><b>Salary:</b> ₹<%= emp.getSalary() %></p>
        <% } else { %>
            <p>No employee record found.</p>
        <% } %>
    </div>
</div>

</body>
</html>
