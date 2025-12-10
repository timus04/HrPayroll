<%@ page import="dao.EmployeeDAO, dao.LeaveDAO, model.Employee, model.LeaveRequest, model.User, java.util.*" %>

<%
    User u = (User) session.getAttribute("user");

    if(u == null){
        response.sendRedirect("login.jsp");
        return;
    }

    Employee emp = new EmployeeDAO().findByEmail(u.getEmail());

    List<LeaveRequest> leaves = new ArrayList<>();
    if(emp != null){
        leaves = new LeaveDAO().getLeavesByEmployeeId(emp.getId());
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Apply Leave</title>
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>

body{
    margin:0;
    background:#f2f4f8;
    font-family:'Segoe UI';
}

/* NAVBAR FIXED */
.navbar{
    background:#0B1E39;
    color:white;
    padding:18px;
    font-size:24px;
    position:fixed;
    top:0;
    left:0;
    width:100%;
    z-index:1000;
}

/* SIDEBAR FIXED */
.sidebar{
    width:240px;
    background:#12263A;
    height:100vh;
    position:fixed;
    top:60px;
    left:0;
    overflow-y:auto;
    padding-top:20px;
}

.sidebar a{
    display:flex;
    align-items:center;
    padding:14px 20px;
    gap:10px;
    text-decoration:none;
    color:#d7dde5;
}
.sidebar a:hover{
    background:#0ABFBC;
    color:white;
}

.main{
    margin-left:260px;
    padding-top:100px;
    padding:30px;
}

/* FORM CARD */
.card{
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 4px 12px rgba(0,0,0,0.1);
    margin-bottom:25px;
}

label{
    font-weight:600;
}
input, select{
    padding:10px;
    width:100%;
    font-size:16px;
    margin-top:6px;
    border:1px solid #ccc;
    border-radius:6px;
}

button{
    padding:14px;
    background:#0B1E39;
    color:white;
    border:none;
    border-radius:6px;
    margin-top:15px;
    cursor:pointer;
    width:100%;
    font-size:16px;
    font-weight:600;
}
button:hover{
    background:#0ABFBC;
}

/* SUCCESS / ERROR MSG */
.msg-box{
    padding:12px;
    border-radius:6px;
    margin-bottom:20px;
    font-size:16px;
    font-weight:600;
}
.success{ background:#d4edda; color:#155724; }
.error{ background:#f8d7da; color:#721c24; }

/* TABLE */
table{
    width:100%;
    border-collapse:collapse;
    margin-top:10px;
}
th, td{
    padding:12px;
    border-bottom:1px solid #ccc;
    text-align:center;
}
th{
    background:#0B1E39;
    color:white;
}

.status-pending{ color:orange;font-weight:bold; }
.status-approved{ color:green;font-weight:bold; }
.status-rejected{ color:red;font-weight:bold; }

</style>
</head>

<body>

<div class="navbar">Apply Leave</div>

<div class="sidebar">
    <a href="userHome.jsp"><span class="material-icons">dashboard</span> Dashboard</a>
    <a href="employee.jsp"><span class="material-icons">person</span> My Profile</a>
    <a href="department.jsp"><span class="material-icons">groups</span> My Department</a>
    <a href="salary.jsp"><span class="material-icons">payments</span> My Salary</a>
    <a href="leave.jsp"><span class="material-icons">calendar_month</span> Apply Leave</a>
</div>

<div class="main">

<%
    String msg = request.getParameter("msg");
    if ("success".equals(msg)) {
%>
    <div class="msg-box success">✔ Leave request submitted successfully!</div>

<%
    } else if ("error".equals(msg)) {
%>
    <div class="msg-box error">✖ Something went wrong! Please try again.</div>
<%
    }
%>

<!-- APPLY FORM -->
<div class="card">
    <h2>Apply for Leave</h2>

    <form action="ApplyLeaveServlet" method="post">

        <label>Leave Type</label>
        <select name="leaveType" required>
            <option>Casual</option>
            <option>Sick</option>
            <option>Annual</option>
        </select>

        <label>From Date</label>
        <input type="date" name="fromDate" required>

        <label>To Date</label>
        <input type="date" name="toDate" required>

        <label>Reason</label>
        <input type="text" name="reason" placeholder="Enter reason..." required>

        <button>Submit Request</button>
    </form>
</div>

<!-- LEAVE LIST -->
<div class="card">
    <h2>My Leave Requests</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Type</th>
            <th>From</th>
            <th>To</th>
            <th>Status</th>
        </tr>

        <% if(leaves.size() == 0){ %>
            <tr>
                <td colspan="5">No leave requests found.</td>
            </tr>

        <% } else {
            for(LeaveRequest lr : leaves){ %>

            <tr>
                <td><%= lr.getId() %></td>
                <td><%= lr.getLeaveType() %></td>
                <td><%= lr.getFromDate() %></td>
                <td><%= lr.getToDate() %></td>
                <td>
                    <% if(lr.getStatus().equalsIgnoreCase("PENDING")){ %>
                        <span class="status-pending">Pending</span>
                    <% } else if(lr.getStatus().equalsIgnoreCase("APPROVED")){ %>
                        <span class="status-approved">Approved</span>
                    <% } else { %>
                        <span class="status-rejected">Rejected</span>
                    <% } %>
                </td>
            </tr>

        <% }} %>

    </table>
</div>

</div>

</body>
</html>
