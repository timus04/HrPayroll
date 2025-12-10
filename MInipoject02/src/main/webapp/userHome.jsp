<%@ page import="model.User" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    User u = (User)session.getAttribute("user");
    if(u==null){ response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head>
<title>User Dashboard</title>
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>
body{ margin:0; font-family:'Segoe UI',sans-serif; background:#E9ECF3; }
.navbar{ background:#0B1E39; color:white; padding:18px 25px;
         font-size:26px; display:flex; justify-content:space-between; align-items:center; }

.sidebar{ width:240px; background:#12263A; height:100vh;
          position:fixed; left:0; top:60px; padding-top:20px; }

.sidebar a{ display:flex; align-items:center; gap:10px; padding:14px 20px;
            color:#d7dde5; text-decoration:none; font-size:17px; }

.sidebar a:hover{ background:#0ABFBC; color:white; }

.main{ margin-left:260px; padding:40px; }

.card{ background:white; padding:30px; border-radius:14px;
       text-align:center; box-shadow:0 6px 16px rgba(0,0,0,0.12);
       transition:0.3s; cursor:pointer; }

.card:hover{ transform:translateY(-6px); }

.grid{ display:grid; grid-template-columns:repeat(2,1fr); gap:25px; }
</style>

</head>
<body>

<div class="navbar">
    User Dashboard
    <div style="display:flex; align-items:center; gap:10px;">
        <span class="material-icons">account_circle</span> <%= u.getUsername() %>
        <a href="login.jsp" style="color:white;"><span class="material-icons">logout</span></a>
    </div>
</div>

<div class="sidebar">
    <a href="userHome.jsp"><span class="material-icons">dashboard</span> Dashboard</a>
    <a href="employee.jsp"><span class="material-icons">person</span> My Profile</a>
    <a href="department.jsp"><span class="material-icons">groups</span> My Department</a>
    <a href="salary.jsp"><span class="material-icons">payments</span> My Salary</a>
    <a href="leave.jsp"><span class="material-icons">calendar_month</span> Apply Leave</a>
</div>

<div class="main">
    <h2>Welcome, <%= u.getUsername() %></h2>

    <div class="grid">

        <a href="employee.jsp" style="text-decoration:none; color:inherit;">
            <div class="card">
                <span class="material-icons" style="font-size:50px;color:#0B1E39;">person</span>
                <h3>My Profile</h3>
            </div>
        </a>

        <a href="department.jsp" style="text-decoration:none; color:inherit;">
            <div class="card">
                <span class="material-icons" style="font-size:50px;color:#0B1E39;">groups</span>
                <h3>My Department</h3>
            </div>
        </a>

        <a href="salary.jsp" style="text-decoration:none; color:inherit;">
            <div class="card">
                <span class="material-icons" style="font-size:50px;color:#0B1E39;">payments</span>
                <h3>My Salary</h3>
            </div>
        </a>

        <a href="leave.jsp" style="text-decoration:none; color:inherit;">
            <div class="card">
                <span class="material-icons" style="font-size:50px;color:#0B1E39;">calendar_month</span>
                <h3>Apply Leave</h3>
            </div>
        </a>

    </div>
</div>

</body>
</html>