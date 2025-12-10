<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

<style>
    body{
        margin:0;
        padding:0;
        font-family:'Segoe UI', Arial;
        height:100vh;
        display:flex;
        justify-content:center;
        align-items:center;
        background:linear-gradient(120deg,#0f2027,#203a43,#2c5364);
        cursor: default;
    }

    .container{
        width:450px;
        background:rgba(255,255,255,0.12);
        backdrop-filter:blur(15px);
        padding:40px;
        border-radius:22px;
        box-shadow:0 20px 45px rgba(0,0,0,0.45);
        border:1px solid rgba(255,255,255,0.25);
        animation:fadeIn .7s ease-out;
        color:white;
    }

    @keyframes fadeIn{
        from{opacity:0; transform:translateY(25px);}
        to{opacity:1; transform:translateY(0);}
    }

    h2{
        text-align:center;
        margin-bottom:25px;
        font-size:32px;
        font-weight:700;
        letter-spacing:1px;
    }

    .input-group{
        margin-bottom:20px;
    }

    .input-group label{
        font-size:15px;
        color:#e6e6e6;
        margin-bottom:6px;
        display:block;
    }

    .input-group input{
        width:100%;
        padding:12px;
        border-radius:12px;
        border:none;
        outline:none;
        font-size:15px;
        background:rgba(255,255,255,0.18);
        color:white;
        transition:0.25s;
        border:1px solid transparent;
        cursor:text;
    }

    .input-group input:hover,
    .input-group input:focus{
        border:1px solid #71d4ff;
        background:rgba(255,255,255,0.28);
    }

    .btn{
        width:100%;
        padding:14px;
        background:#00c6ff;
        border:none;
        border-radius:14px;
        font-size:17px;
        cursor:pointer;
        color:white;
        font-weight:600;
        transition:0.25s;
        margin-top:10px;
        box-shadow:0 4px 12px rgba(0,198,255,0.5);
    }

    .btn:hover{
        background:#0098cc;
        transform:scale(1.03);
        box-shadow:0 6px 18px rgba(0,155,210,0.55);
    }

    .bottom-text{
        margin-top:20px;
        text-align:center;
        font-size:15px;
        color:#e7e7e7;
    }

    .bottom-text a{
        color:#00c6ff;
        font-weight:bold;
        text-decoration:none;
        transition:0.2s;
        cursor:pointer;
    }

    .bottom-text a:hover{
        color:#4dd9ff;
    }
</style>
</head>

<body>

<% 
String msg = request.getParameter("msg"); 
if("exists".equals(msg)){ %>
<script>alert("⚠ Username already exists! Try another.");</script>
<% } 
if("error".equals(msg)){ %>
<script>alert("❌ Registration failed.");</script>
<% } %>

<div class="container">
    <h2>Create Account</h2>

    <form action="RegisterServlet" method="post">
        
        <div class="input-group">
            <label>Full Name</label>
            <input type="text" name="name" required>
        </div>

        <div class="input-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>

        <div class="input-group">
            <label>Username</label>
            <input type="text" name="username" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <button class="btn" type="submit">Register</button>
    </form>

    <div class="bottom-text">
        Already have an account? <a href="login.jsp">Login</a>
    </div>
</div>

</body>
</html>
