<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.codegnan.model.CricketPlayer" %>

<%
    // Session check
    if (session.getAttribute("loggedIn") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    CricketPlayer player = (CricketPlayer) request.getAttribute("player");

    if (player == null) {
        response.sendRedirect("players");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Player</title>
<style>
body{
    background:linear-gradient(120deg,#0a1a3a,#001f54);
    font-family:Segoe UI;
    margin:0;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
    color:white;
}
.card{
    width:420px;
    padding:35px;
    border-radius:18px;
    background:rgba(255,255,255,0.08);
    box-shadow:0 18px 35px rgba(0,0,0,0.5);
}
h2{
    text-align:center;
    margin-bottom:22px;
    color:#90e0ef;
}
input{
    width:100%;
    padding:12px;
    margin:10px 0;
    border:none;
    border-radius:10px;
    font-size:15px;
}
input:focus{
    outline:2px solid #00b4d8;
}
button{
    width:100%;
    padding:12px;
    margin-top:15px;
    border:none;
    border-radius:10px;
    background:#00b4d8;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
}
button:hover{
    background:#0096c7;
}
a{
    display:block;
    text-align:center;
    margin-top:15px;
    text-decoration:none;
    font-weight:bold;
    color:#90e0ef;
}
</style>
</head>

<body>

<div class="card">
    <h2>✏ Update Player</h2>

    <form action="edit-player" method="post">

        <!-- ID readonly -->
        <input type="text" name="id" value="<%= player.getId() %>" readonly>

        <input type="text" name="name" value="<%= player.getName() %>" required>
        <input type="text" name="role" value="<%= player.getRole() %>" required>

        <input type="number" name="matches" value="<%= player.getMatches() %>" required>
        <input type="number" name="runs" value="<%= player.getRuns() %>" required>
        <input type="number" name="wickets" value="<%= player.getWickets() %>" required>

        <button type="submit">✅ Update Player</button>
    </form>

    <a href="players">← Back to Players</a>
</div>

</body>
</html>
