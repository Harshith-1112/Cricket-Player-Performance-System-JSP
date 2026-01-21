<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>
<style>
body{
   background:linear-gradient(120deg,#0b3c5d,#1e90ff);
   font-family:Segoe UI;
   display:flex;
   justify-content:center;
   align-items:center;
   height:100vh;
}
.login{
   background:white;
   padding:40px;
   width:320px;
   border-radius:15px;
   box-shadow:0 25px 45px rgba(0,0,0,.3);
}
h1{text-align:center;color:#0b3c5d;}
input{
   width:100%;
   padding:10px;
   margin:10px 0;
   border-radius:6px;
   border:1px solid #ccc;
}
button{
   width:100%;
   padding:10px;
   background:#0b3c5d;
   color:white;
   border:none;
   border-radius:6px;
   font-size:16px;
   cursor:pointer;
}
button:hover{background:#06263a;}
.err{
   color:red;
   text-align:center;
   font-size:14px;
}
</style>
</head>
<body>
<div class="login">
<h1>Login</h1>

<% if(request.getParameter("error")!=null){ %>
<p class="err">❌ Invalid Username or Password</p>
<% } %>

<form action="login" method="post">
   <input type="text" name="username" placeholder="Username" required>
   <input type="password" name="password" placeholder="Password" required>
   <button>Login</button>
</form>
</div>
</body>
</html>
