<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.EmployeeDAO, model.Employee" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    EmployeeDAO dao = new EmployeeDAO();
    Employee emp = dao.getById(id);

    if (emp == null) {
        out.println("<h2>Employee Not Found!</h2>");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Update Salary</title>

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
    top:0;
    left:0;
    width:100%;
    height:100%;
    background: rgba(0,0,0,0.45);
    display:flex;
    justify-content:center;
    align-items:center;
}
.popup-box {
    background:white;
    width:350px;
    padding:25px;
    border-radius:12px;
    text-align:center;
    box-shadow:0 8px 25px rgba(0,0,0,0.25);
}
.popup-box h3 { color:#155724; margin-bottom:20px; }
.popup-box button{
    padding:10px 20px;
    background:#0B1E39;
    color:white;
    border:none;
    border-radius:6px;
    cursor:pointer;
}
.popup-box button:hover { background:#0ABFBC; }

/* FORM BOX */
.box{
    width:450px;
    background:#fff;
    margin:auto;
    padding:25px;
    margin-top:10px;
    border-radius:12px;
    box-shadow:0 8px 25px rgba(0,0,0,0.15);
}

h2{text-align:center;color:#0B1E39;margin-bottom:25px;}

label{font-weight:600;}
input{
    width:100%;padding:10px;font-size:16px;
    border:1px solid #aaa;border-radius:6px;margin-bottom:18px;
}

.btn{
    width:100%;background:#0B1E39;color:white;
    padding:12px;font-size:16px;border:none;border-radius:6px;
    cursor:pointer;font-weight:600;
}
.btn:hover{background:#0ABFBC;}

.back-btn {
    display:block;
    text-align:center;
    margin-top:20px;
    padding:10px;
    background:#aaa;
    color:white;
    border-radius:6px;
    text-decoration:none;
}
.back-btn:hover{ background:#888; }
</style>

</head>
<body>

<%
    String msg = request.getParameter("msg");
    if ("updated".equals(msg)) {
%>
<div class="popup-bg" id="popup">
    <div class="popup-box">
        <h3>✔ Salary Updated Successfully!</h3>
        <button onclick="document.getElementById('popup').style.display='none'">OK</button>
    </div>
</div>
<%
    }
%>

<div class="box">

<h2>Update Salary</h2>

<form action="UpdateSalaryServlet" method="post">

    <input type="hidden" name="id" value="<%= emp.getId() %>">

    <label>Employee Name</label>
    <input type="text" value="<%= emp.getName() %>" disabled>

    <label>Phone</label>
    <input type="text" name="phone" value="<%= emp.getPhone() %>" required>

    <label>Current Salary</label>
    <input type="text" value="₹ <%= emp.getSalary() %>" disabled>

    <label>New Salary</label>
    <input type="number" name="salary" required>

    <button type="submit" class="btn">Submit</button>
</form>

<a href="manageEmployees.jsp" class="back-btn">← Back</a>

</div>

</body>
</html>
