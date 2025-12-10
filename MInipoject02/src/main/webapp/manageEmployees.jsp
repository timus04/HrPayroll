<%@ page import="dao.EmployeeDAO, dao.DepartmentDAO, model.Employee, model.Department, java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Employees</title>
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>

/* same theme */
body{ margin:0; font-family:'Segoe UI', Arial; background:#E9ECF3; }
.navbar{ background:#0B1E39; color:white; padding:18px 28px; font-size:26px; display:flex; justify-content:space-between; align-items:center; }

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

.main{ margin-left:260px; padding:30px; }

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

.btn{ background:#0ABFBC; color:white; padding:8px 14px; border:none; border-radius:6px; cursor:pointer; }

.edit{
    background:#2b8cff;
    color:white;
    padding:6px 10px;
    border-radius:6px;
    text-decoration:none;
}
.del{
    background:#ff4c4c;
    color:white;
    padding:6px 10px;
    border-radius:6px;
    text-decoration:none;
}

.form-grid{
    display:grid;
    grid-template-columns:repeat(2,1fr);
    gap:10px;
    margin-bottom:12px;
}

</style>	
</head>
<body>

<div class="navbar">Admin Panel - Employees</div>

<div class="sidebar">

    <a href="adminHome.jsp">
        <span class="material-icons">dashboard</span> Dashboard
    </a>

    <a href="manageEmployees.jsp">
        <span class="material-icons">people</span> Manage Employees
    </a>

    <a href="manageDepartments.jsp">
        <span class="material-icons">apartment</span> Manage Departments
    </a>

    <a href="manageSalary.jsp">
        <span class="material-icons">payments</span> Manage Salary
    </a>

    <a href="adminLeaves.jsp">
        <span class="material-icons">event_note</span> Leaves
    </a>

    <a href="login.jsp">
        <span class="material-icons">logout</span> Logout
    </a>

</div>

<div class="main">
    <h2>Manage Employees</h2>
    <div class="box">

        <% 
            DepartmentDAO ddao = new DepartmentDAO();
            List<Department> depts = ddao.getAllDepartments();
            EmployeeDAO edao = new EmployeeDAO();
            List<Employee> emps = edao.getAllEmployees();

            String msg = request.getParameter("msg");

            if("added".equals(msg)){ %>
                <script>alert('Employee added');</script>
        <% } else if("updated".equals(msg)){ %>
                <script>alert('Updated');</script>
        <% } else if("deleted".equals(msg)){ %>
                <script>alert('Deleted');</script>
        <% } else if("error".equals(msg)){ %>
                <script>alert('Error occurred');</script>
        <% } %>

        <!-- ADD FORM -->
        <form action="AddEmployeeServlet" method="post" style="margin-bottom:18px;">
            <div class="form-grid">
                <input type="text" name="name" placeholder="Full name" required style="padding:8px;">
                <input type="email" name="email" placeholder="Email" required style="padding:8px;">
                <input type="text" name="phone" placeholder="Phone" style="padding:8px;">
                <select name="department" style="padding:8px;">
                    <option value="">-- Select Department --</option>

                    <% for(Department d : depts) { %>
                        <option value="<%= d.getId() %>"><%= d.getName() %></option>
                    <% } %>

                </select>

                <input type="number" step="0.01" name="salary" placeholder="Salary" style="padding:8px;">
                <div></div>
            </div>

            <button class="btn" type="submit">Add Employee</button>
        </form>

        <!-- EMPLOYEE TABLE -->
        <table>
            <tr>
                <th>ID</th><th>Name</th><th>Email</th><th>Phone</th><th>Department</th><th>Salary</th><th>Action</th>
            </tr>

            <% for(Employee e : emps) { %>
                <tr>
                    <td><%= e.getId() %></td>
                    <td><%= e.getName() %></td>
                    <td><%= e.getEmail() %></td>
                    <td><%= e.getPhone() %></td>
                    <td><%= (e.getDepartment() != null) ? e.getDepartment().getName() : "-" %></td>
                    <td><%= e.getSalary() %></td>

                    <td>
                        <a class="edit" href="editEmployee.jsp?id=<%= e.getId() %>">Edit</a>
                        &nbsp;
                        <a class="del" href="DeleteEmployeeServlet?id=<%= e.getId() %>" onclick="return confirm('Delete employee?')">Delete</a>
                    </td>
                </tr>
            <% } %>

        </table>

    </div>
</div>

</body>
</html>
