<%@ page import="dao.LeaveDAO, dao.EmployeeDAO, model.LeaveRequest, model.Employee, model.User, java.util.*" %>

<%
    User admin = (User) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<LeaveRequest> leaves = new LeaveDAO().getAllLeaves();
%>

<!DOCTYPE html>
<html>
<head>
<title>Manage Leaves</title>
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>
body{
    margin:0;
    font-family:'Segoe UI';
    background:#E9ECF3;
}

/* NAVBAR */
.navbar{
    background:#0B1E39;
    color:white;
    padding:18px;
    font-size:24px;
}

/* SIDEBAR */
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
    padding:14px 20px;
    color:#d7dde5;
    text-decoration:none;
}
.sidebar a:hover{
    background:#0ABFBC;
    color:white;
}

/* MAIN */
.main{
    margin-left:260px;
    padding:40px;
}

h2{
    margin:0 0 15px 0;
    color:#0B1E39;
}

/* TABLE */
table{
    width:100%;
    border-collapse:collapse;
    background:white;
    border-radius:8px;
    overflow:hidden;
    margin-top:20px;
    box-shadow:0 4px 12px rgba(0,0,0,0.1);
}
th{
    background:#0B1E39;
    color:white;
    padding:12px;
    text-align:center;
}
td{
    padding:12px;
    border-bottom:1px solid #ddd;
    text-align:center;
}

.status-pending{ color:orange; font-weight:bold; }
.status-approved{ color:green; font-weight:bold; }
.status-rejected{ color:red; font-weight:bold; }

/* BUTTONS */
button{
    padding:6px 14px;
    border:none;
    border-radius:6px;
    cursor:pointer;
    font-weight:600;
}
.approve{
    background:#28a745;
    color:white;
}
.reject{
    background:#dc3545;
    color:white;
}
</style>
</head>

<body>

<div class="navbar">Manage Leave Requests</div>

<div class="sidebar">
    <a href="adminHome.jsp"><span class="material-icons">dashboard</span> Dashboard</a>
    <a href="manageEmployees.jsp"><span class="material-icons">people</span> Employees</a>
    <a href="manageSalary.jsp"><span class="material-icons">payments</span> Salary</a>
    <a href="manageDepartments.jsp"><span class="material-icons">business</span> Departments</a>
    <a href="adminLeaves.jsp"><span class="material-icons">calendar_month</span> Leaves</a>
    <a href="login.jsp"><span class="material-icons">logout</span> Logout</a>
</div>

<div class="main">

<h2>Leave Requests</h2>

<table>
<tr>
    <th>ID</th>
    <th>Employee</th>
    <th>Type</th>
    <th>From</th>
    <th>To</th>
    <th>Reason</th>
    <th>Status</th>
    <th>Action</th>
</tr>

<%
if (leaves != null && leaves.size() > 0) {
    for (LeaveRequest lr : leaves) {

        // Employee null? show Unknown but don't skip
        Employee emp = lr.getEmployee();
        String empName = (emp != null) ? emp.getName() : "Unknown";
%>

<tr>
    <td><%= lr.getId() %></td>
    <td><%= empName %></td>
    <td><%= lr.getLeaveType() %></td>
    <td><%= lr.getFromDate() %></td>
    <td><%= lr.getToDate() %></td>
    <td><%= lr.getReason() %></td>

    <td>
        <% if (lr.getStatus().equalsIgnoreCase("PENDING")) { %>
            <span class="status-pending">Pending</span>
        <% } else if (lr.getStatus().equalsIgnoreCase("APPROVED")) { %>
            <span class="status-approved">Approved</span>
        <% } else { %>
            <span class="status-rejected">Rejected</span>
        <% } %>
    </td>

    <td>
        <% if (lr.getStatus().equalsIgnoreCase("PENDING")) { %>

            <form action="ApproveLeaveServlet" method="post" style="display:inline;">
                <input type="hidden" name="id" value="<%= lr.getId() %>">
                <button class="approve">Approve</button>
            </form>

            <form action="RejectLeaveServlet" method="post" style="display:inline;">
                <input type="hidden" name="id" value="<%= lr.getId() %>">
                <button class="reject">Reject</button>
            </form>

        <% } else { %>
            ---
        <% } %>
    </td>
</tr>

<% } } else { %>

<tr>
    <td colspan="8" style="text-align:center;">No leave requests found.</td>
</tr>

<% } %>

</table>

</div>

</body>
</html>
