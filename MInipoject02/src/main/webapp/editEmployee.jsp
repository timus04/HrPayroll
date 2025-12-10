<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.EmployeeDAO, dao.DepartmentDAO, model.Employee, model.Department, java.util.*" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    EmployeeDAO edao = new EmployeeDAO();
    Employee emp = edao.getById(id);

    if(emp == null){
        out.println("<h2>Employee Not Found!</h2>");
        return;
    }

    DepartmentDAO ddao = new DepartmentDAO();
    List<Department> deptList = ddao.getAllDepartments();
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Employee</title>

<style>
body{
    background:#E9ECF3;
    font-family:'Segoe UI';
    margin:0;
    padding:40px;
}

/* POPUP */
.popup-bg {
    position: fixed;
    top:0; left:0;
    width:100%; height:100%;
    background: rgba(0,0,0,0.45);
    display:flex;
    justify-content:center;
    align-items:center;
    z-index:999;
}
.popup-box {
    background:white;
    width:380px;
    padding:25px;
    border-radius:12px;
    text-align:center;
    box-shadow:0 10px 30px rgba(0,0,0,0.25);
}
.popup-box h3 { color:#155724; font-size:22px; }
.popup-box button{
    margin-top:20px;
    padding:10px 22px;
    background:#0B1E39;
    color:white;
    border:none;
    border-radius:6px;
    cursor:pointer;
    font-size:15px;
}
.popup-box button:hover { background:#0ABFBC; }

/* MAIN BOX */
.box{
    width:550px;
    background:#fff;
    margin:auto;
    padding:25px;
    border-radius:12px;
    box-shadow:0 8px 25px rgba(0,0,0,0.15);
}

h2{text-align:center;color:#0B1E39;margin-bottom:25px;}

label{font-weight:600;margin-bottom:4px;display:block;}
input, select{
    width:100%;padding:10px;font-size:16px;
    border:1px solid #aaa;border-radius:6px;margin-bottom:18px;
}

.btn{
    width:100%;
    background:#0B1E39;
    color:white;
    padding:12px;
    font-size:16px;
    border:none;
    border-radius:6px;
    cursor:pointer;
    font-weight:600;
}
.btn:hover{background:#0ABFBC;}

.back-btn {
    display:block;
    text-align:center;
    margin-top:15px;
    padding:10px;
    width:150px;
    background:#888;
    color:white;
    border-radius:6px;
    text-decoration:none;
}
</style>

</head>
<body>

<%
    String msg = request.getParameter("msg");
    if("updated".equals(msg)){
%>
<div class="popup-bg" id="popup">
    <div class="popup-box">
        <h3>✔ Employee Updated Successfully!</h3>
        <button onclick="document.getElementById('popup').style.display='none';">OK</button>
    </div>
</div>
<%
    }
%>

<div class="box">
<h2>Edit Employee Details</h2>

<form action="UpdateEmployeeServlet" method="post">

    <input type="hidden" name="id" value="<%= emp.getId() %>">

    <label>Employee Name</label>
    <input type="text" name="name" value="<%= emp.getName() %>" required>

    <label>Email</label>
    <input type="email" name="email" value="<%= emp.getEmail() %>" required>

    <label>Phone Number</label>
    <input type="text" name="phone" value="<%= emp.getPhone() %>" required>

    <label>Current Salary</label>
    <input type="number" value="<%= emp.getSalary() %>" readonly>

    <label>New Salary</label>
    <input type="number" name="salary" placeholder="Enter new salary" required>

    <label>Department</label>
    <select name="department" required>
        <option value="">-- Select Department --</option>

        <% for(Department d : deptList){ %>
            <option value="<%= d.getId() %>"
                <%= (emp.getDepartment()!=null && emp.getDepartment().getId()==d.getId()) ? "selected" : "" %>>
                <%= d.getName() %>
            </option>
        <% } %>
    </select>

    <button class="btn">Submit</button>
</form>

<a href="manageEmployees.jsp" class="back-btn">← Back</a>

</div>

</body>
</html>
