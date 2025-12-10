<%@ page import="dao.DepartmentDAO, model.Department, java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Departments</title>
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>

/* same admin theme */
body{ margin:0; font-family:'Segoe UI', Arial; background:#E9ECF3; }

.navbar{
    background:#0B1E39;
    color:white;
    padding:18px 28px;
    font-size:26px;
    display:flex;
    justify-content:space-between;
    align-items:center;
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
    gap:10px;
    padding:14px 22px;
    color:#d7dde5;
    text-decoration:none;
    font-size:16px;
}
.sidebar a:hover{
    background:#0ABFBC;
    color:white;
}

.material-icons{
    font-size:20px;
}

.main{
    margin-left:260px;
    padding:30px;
}

.box{
    background:white;
    padding:20px;
    border-radius:12px;
    box-shadow:0 6px 18px rgba(0,0,0,0.1);
}

table{
    width:100%;
    border-collapse:collapse;
}
th,td{
    padding:10px;
    border-bottom:1px solid #eee;
    text-align:left;
}

.btn{
    background:#0ABFBC;
    color:white;
    padding:8px 14px;
    border:none;
    border-radius:6px;
    cursor:pointer;
}

.del{
    background:#ff4c4c;
    color:white;
    padding:6px 10px;
    border-radius:6px;
    text-decoration:none;
}

</style>

</head>
<body>

<div class="navbar">Admin Panel - Departments</div>

<div class="sidebar">
    <a href="adminHome.jsp"><span class="material-icons">dashboard</span> Dashboard</a>
    <a href="manageEmployees.jsp"><span class="material-icons">people</span> Manage Employees</a>
    <a href="manageDepartments.jsp"><span class="material-icons">apartment</span> Manage Departments</a>
    <a href="manageSalary.jsp"><span class="material-icons">payments</span> Manage Salary</a>
    <a href="adminLeaves.jsp"><span class="material-icons">event_note</span> Leaves</a>
    <a href="login.jsp"><span class="material-icons">logout</span> Logout</a>
</div>

<div class="main">
    
    <h2>Manage Departments</h2>

    <div class="box">

        <!-- Add Department Form -->
        <form action="AddDepartmentServlet" method="post" style="display:flex; gap:10px;">
            <input type="text" name="name" placeholder="New Department name" required style="flex:1; padding:8px;">
            <button class="btn" type="submit">Add Department</button>
        </form>

        <br/>

        <% 
            DepartmentDAO ddao = new DepartmentDAO();
            List<Department> list = ddao.getAllDepartments();
        %>

        <!-- Department Table -->
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Action</th>
            </tr>

            <% for(Department d : list) { %>
            <tr>
                <td><%= d.getId() %></td>
                <td><%= d.getName() %></td>
                <td>
                    <a class="del" 
                       href="DeleteDepartmentServlet?id=<%= d.getId() %>" 
                       onclick="return confirm('Delete this department?')">Delete</a>
                </td>
            </tr>
            <% } %>

        </table>

    </div>

</div>

</body>
</html>
