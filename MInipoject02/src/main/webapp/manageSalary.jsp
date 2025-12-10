<%@ page import="dao.EmployeeDAO, model.Employee, java.util.*" %>
<%@ page import="model.User" %>

<%
    // Check admin login
    User admin = (User) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Fetch all employees
    EmployeeDAO dao = new EmployeeDAO();
    List<Employee> list = dao.getAllEmployees();
%>

<!DOCTYPE html>
<html>
<head>
<title>Manage Salary</title>
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>
body{margin:0;font-family:'Segoe UI';background:#E9ECF3;}
.navbar{background:#0B1E39;color:white;padding:18px;font-size:24px;}

.sidebar{
    width:240px;background:#12263A;height:100vh;
    position:fixed;left:0;top:60px;padding-top:20px;
}
.sidebar a{
    display:flex;align-items:center;gap:10px;
    padding:14px 20px;color:#d7dde5;text-decoration:none;
}
.sidebar a:hover{background:#0ABFBC;color:white;}

.main{margin-left:260px;padding:40px;}

table{width:100%;border-collapse:collapse;margin-top:20px;}
th,td{padding:12px;background:white;font-size:16px;}
th{background:#0B1E39;color:white;}

.btn{
    padding:6px 14px;border:none;border-radius:6px;
    color:white;cursor:pointer;
}
.edit{background:#0ABFBC;}
.edit:hover{background:#088f8e;}
</style>
</head>

<body>

<div class="navbar">Manage Salary</div>

<div class="sidebar">
    <a href="adminHome.jsp"><span class="material-icons">dashboard</span> Dashboard</a>
    <a href="manageEmployees.jsp"><span class="material-icons">people</span> Manage Employees</a>
    <a href="manageDepartments.jsp"><span class="material-icons">apartment</span> Departments</a>
    <a href="manageSalary.jsp"><span class="material-icons">payments</span> Salary</a>
    <a href="adminLeaves.jsp"><span class="material-icons">event_note</span> Leaves</a>
    <a href="login.jsp"><span class="material-icons">logout</span> Logout</a>
</div>

<div class="main">

<h2>Employee Salary List</h2>

<table border="1">
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Phone</th>        <!-- ✅ NEW COLUMN -->
    <th>Salary</th>
    <th>Action</th>
</tr>

<%
    if (list != null) {
        for (Employee e : list) {
%>
<tr>
    <td><%= e.getId() %></td>
    <td><%= e.getName() %></td>
    <td><%= e.getEmail() %></td>

    <!-- PHONE NUMBER -->
    <td><%= (e.getPhone() != null ? e.getPhone() : "N/A") %></td>

    <td>₹ <%= e.getSalary() %></td>

    <td>
        <form action="updateSalary.jsp" method="post">
            <input type="hidden" name="id" value="<%= e.getId() %>">
            <button class="btn edit">Edit</button>
        </form>
    </td>
</tr>
<%
        }
    }
%>

</table>

</div>

</body>
</html>
