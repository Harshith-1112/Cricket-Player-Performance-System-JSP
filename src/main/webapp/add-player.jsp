<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Add Player</title>
<style>
body{
   background:linear-gradient(120deg,#43cea2,#185a9d);
   font-family:Segoe UI;
   display:flex;
   justify-content:center;
   align-items:center;
   height:100vh;
}
.card{
   background:white;
   padding:35px;
   width:360px;
   border-radius:15px;
   box-shadow:0 20px 40px rgba(0,0,0,.25);
}
h1{text-align:center;color:#185a9d;}
input{
   width:100%;
   padding:10px;
   margin:8px 0;
   border-radius:6px;
   border:1px solid #ccc;
}
button{
   width:100%;
   padding:10px;
   margin-top:10px;
   background:#185a9d;
   color:white;
   border:none;
   border-radius:6px;
   font-size:16px;
   cursor:pointer;
}
button:hover{background:#0b3c5d;}
a{
   display:block;
   margin-top:15px;
   text-align:center;
   text-decoration:none;
   color:#185a9d;
}
</style>
</head>
<body>

<div class="card">
<h1>➕ Add Player</h1>

<form action="add-player" method="post">
   <input type="number" name="id" placeholder="Player ID" required>
   <input type="text" name="name" placeholder="Player Name" required>
   <input type="text" name="role" placeholder="Role (Batsman/Bowler)" required>
   <input type="number" name="matches" placeholder="Matches" required>
   <input type="number" name="runs" placeholder="Runs" required>
   <input type="number" name="wickets" placeholder="Wickets" required>
   <button>Add Player</button>
</form>

<a href="players">← Back</a>
</div>

</body>
</html>
