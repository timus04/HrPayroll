<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.*" %>

<%
    long totalEmp = new EmployeeDAO().countEmployees();
    long totalDept = new DepartmentDAO().countDepartments();
    long pendingLeaves = new LeaveDAO().countPendingLeaves();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>
body{ margin:0; font-family:'Segoe UI', Arial; background:#E9ECF3; }

/* NAVBAR */
.navbar{
    background:#0B1E39;
    color:white;
    padding:18px 28px;
    font-size:26px;
    font-weight:600;
    display:flex;
    justify-content:space-between;
    align-items:center;
}
.user-area{ display:flex; align-items:center; gap:12px; font-size:16px; }

/* SIDEBAR */
.sidebar{
    width:240px;
    background:#12263A;
    height:100vh;
    position:fixed;
    left:0; top:60px;
    padding-top:20px;
}
.sidebar a{
    display:flex;
    align-items:center;
    gap:12px;
    padding:14px 22px;
    color:#d7dde5;
    text-decoration:none;
    font-size:17px;
}
.sidebar a:hover{ background:#0ABFBC; color:white; }

/* MAIN */
.main{ margin-left:260px; padding:40px; }

/* GRID */
.grid{
    display:grid;
    grid-template-columns:repeat(3, minmax(260px,1fr));
    gap:28px;
    margin-top:20px;
}

/* CARD */
.card{
    background:white;
    padding:28px;
    border-radius:14px;
    box-shadow:0 6px 18px rgba(0,0,0,0.10);
    text-align:center;
    border:2px solid transparent;
    cursor:pointer;
    transition:0.2s;
}
.card:hover{
    transform:translateY(-6px);
    border-color:#0ABFBC;
    box-shadow:0 10px 22px rgba(0,0,0,0.18);
}
.card .material-icons{ font-size:48px; margin-bottom:12px; color:#0B1E39; }
.card-title{ font-size:20px; font-weight:600; color:#0B1E39; }
.card-sub{ font-size:16px; margin-top:8px; color:#5c6573; }
</style>

</head>

<body>

<!-- NAV -->
<div class="navbar">
    Admin Dashboard
    <div class="user-area">
        <span class="material-icons">admin_panel_settings</span>
        Hello, Admin Sir
        <a href="login.jsp" style="color:white;">
            <span class="material-icons">logout</span>
        </a>
    </div>
</div>

<!-- SIDEBAR -->
<div class="sidebar">
    <a href="adminHome.jsp"><span class="material-icons">dashboard</span> Dashboard</a>
    <a href="manageEmployees.jsp"><span class="material-icons">people</span> Manage Employees</a>
    <a href="manageDepartments.jsp"><span class="material-icons">apartment</span> Departments</a>
    <a href="manageSalary.jsp"><span class="material-icons">payments</span> Salary</a>
    <a href="adminLeaves.jsp"><span class="material-icons">event_note</span> Leaves</a>
    <a href="login.jsp"><span class="material-icons">logout</span> Logout</a>
</div>

<!-- MAIN -->
<div class="main">

    <h2>Welcome Admin 👑</h2>
    <p style="color:#5c6573; margin-bottom:25px;">Manage employees, departments, salary, and leaves from this dashboard.</p>

    <div class="grid">

        <!-- TOTAL EMPLOYEES -->
        <a href="manageEmployees.jsp" style="text-decoration:none; color:inherit;">
        <div class="card">
            <span class="material-icons">group</span>
            <div class="card-title">Total Employees</div>
            <div class="card-sub"><%= totalEmp %> Employees</div>
        </div>
        </a>

        <!-- TOTAL DEPARTMENTS -->
        <a href="manageDepartments.jsp" style="text-decoration:none; color:inherit;">
        <div class="card">
            <span class="material-icons">apartment</span>
            <div class="card-title">Total Departments</div>
            <div class="card-sub"><%= totalDept %> Departments</div>
        </div>
        </a>
		
			
        <!-- PENDING LEAVES -->
        <a href="adminLeaves.jsp" style="text-decoration:none; color:inherit;">
        <div class="card">
            <span class="material-icons">event_busy</span>
            <div class="card-title">Pending Leaves</div>
            <div class="card-sub"><%= pendingLeaves %> Requests</div>
        </div>
        </a>

    </div>

</div>

</body>
</html>
