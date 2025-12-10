<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="dao.EmployeeDAO" %>
<%@ page import="model.Employee" %>
<%@ page import="model.User" %>

<%
    // user session check
    User u = (User)session.getAttribute("user");
    if(u == null){
        response.sendRedirect("login.jsp");
        return;
    }

    // fetch employee linked with user email
    Employee emp = new EmployeeDAO().findByEmail(u.getEmail());
%>

<!DOCTYPE html>
<html>
<head>
<title>My Department</title>
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>
body{ margin:0; background:#E9ECF3; font-family:'Segoe UI'; }
.navbar{ background:#0B1E39; color:white; padding:18px; font-size:24px; }

.sidebar{
    width:240px; background:#12263A; height:100vh;
    position:fixed; left:0; top:60px; padding-top:20px;
}

.sidebar a{
    display:flex; align-items:center; gap:10px;
    color:#d7dde5; padding:14px 20px; text-decoration:none;
}

.sidebar a:hover{
    background:#0ABFBC; color:white;
}

.main{ margin-left:260px; padding:40px; }

.card{
    background:white; padding:25px; border-radius:12px;
    box-shadow:0 4px 14px rgba(0,0,0,0.1);
}
</style>
</head>

<body>

<div class="navbar">My Department</div>

<div class="sidebar">
    <a href="userHome.jsp"><span class="material-icons">dashboard</span> Dashboard</a>
    <a href="employee.jsp"><span class="material-icons">person</span> My Profile</a>
    <a href="department.jsp"><span class="material-icons">groups</span> My Department</a>
    <a href="salary.jsp"><span class="material-icons">payments</span> My Salary</a>
    <a href="leave.jsp"><span class="material-icons">calendar_month</span> Apply Leave</a>
</div>

<div class="main">
    <h2>Department Information</h2>

    <div class="card">
        <% if(emp != null && emp.getDepartment() != null){ %>
            <h3><%= emp.getDepartment().getName() %></h3>
            <p><b>Department ID:</b> <%= emp.getDepartment().getId() %></p>
        <% } else { %>
            <p>No department assigned yet.</p>
        <% } %>
    </div>
</div>

</body>
</html>
