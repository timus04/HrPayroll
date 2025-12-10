<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>
    body{
        margin:0;
        padding:0;
        font-family:'Segoe UI', Arial;
        height:100vh;
        display:flex;
        justify-content:center;
        align-items:center;
        background: linear-gradient(135deg,#1e3c72,#2a5298);
    }

    .container{
        width:420px;
        background:rgba(255,255,255,0.12);
        backdrop-filter:blur(12px);
        padding:40px 35px;
        border-radius:18px;
        box-shadow:0 15px 35px rgba(0,0,0,0.35);
        color:white;
        animation:fadeIn .7s ease-out;
    }

    @keyframes fadeIn{
        from{opacity:0; transform:translateY(15px);}
        to{opacity:1; transform:translateY(0);}
    }

    .title{
        text-align:center;
        font-size:32px;
        font-weight:700;
        margin-bottom:25px;
        letter-spacing:1px;
    }

    .input-group{
        margin-bottom:20px;
    }

    .input-group label{
        font-size:15px;
        color:#dfe7f0;
        margin-bottom:6px;
        display:block;
    }

    .input-box{
        display:flex;
        align-items:center;
        background:rgba(255,255,255,0.18);
        border-radius:12px;
        padding:10px 12px;
    }

    .input-box .material-icons{
        font-size:22px;
        margin-right:8px;
        color:#f1f1f1;
    }

    .input-box input{
        width:100%;
        padding:10px;
        font-size:15px;
        background:transparent;
        border:none;
        outline:none;
        color:white;
    }

    .btn{
        width:100%;
        padding:12px;
        background:#00c6ff;
        border:none;
        border-radius:12px;
        font-size:17px;
        font-weight:bold;
        color:white;
        cursor:pointer;
        margin-top:10px;
        transition:0.25s;
    }

    .btn:hover{
        background:#0093cc;
        transform:scale(1.02);
    }

    .bottom-text{
        margin-top:18px;
        text-align:center;
        font-size:15px;
        color:#e2e2e2;
    }

    .bottom-text a{
        color:#ffffff;
        font-weight:bold;
        text-decoration:none;
        transition:0.2s;
    }

    .bottom-text a:hover{
        color:#00c6ff;
    }
</style>
</head>

<body>

<% 
String msg = request.getParameter("msg"); 
if("wrong".equals(msg)){ %>
<script>alert("❌ Wrong Username or Password! Try again.");</script>
<% } 
if("registered".equals(msg)){ %>
<script>alert("✔ Registration successful! Now login.");</script>
<% } %>

<div class="container">

    <div class="title">Welcome Back</div>

    <form action="LoginServlet" method="post">
        
        <div class="input-group">
            <label>Username</label>
            <div class="input-box">
                <span class="material-icons">person</span>
                <input type="text" name="username" placeholder="Enter username" required>
            </div>
        </div>

        <div class="input-group">
            <label>Password</label>
            <div class="input-box">
                <span class="material-icons">lock</span>
                <input type="password" name="password" placeholder="Enter password" required>
            </div>
        </div>

        <button class="btn">Login</button>

    </form>

    <div class="bottom-text">
        New user? <a href="register.jsp">Create an account</a>
    </div>

</div>

</body>
</html>
