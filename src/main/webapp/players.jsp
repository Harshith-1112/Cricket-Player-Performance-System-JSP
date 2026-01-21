<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.codegnan.model.CricketPlayer" %>

<%
    // Session check
    if (session.getAttribute("loggedIn") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String role = (String) session.getAttribute("role");
    List<CricketPlayer> players = (List<CricketPlayer>) request.getAttribute("players");
%>

<!DOCTYPE html>
<html>
<head>
<title>Cricket Players</title>

<style>
body{
    font-family:Segoe UI,Arial;
    background:linear-gradient(120deg,#0a1a3a,#001f54);
    margin:0;
    color:white;
}
.header{
    padding:20px;
    text-align:center;
    font-size:28px;
    font-weight:700;
    letter-spacing:2px;
    background:linear-gradient(90deg,#003f88,#0077b6);
}
.container{
    padding:30px;
}
table{
    width:90%;
    margin:auto;
    border-collapse:collapse;
    background:rgba(255,255,255,0.08);
    border-radius:12px;
    overflow:hidden;
    box-shadow:0 18px 30px rgba(0,0,0,0.4);
}
th{
    background:#0077b6;
    padding:12px;
    font-size:16px;
}
td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid rgba(255,255,255,0.1);
}
tr:hover{
    background:rgba(255,255,255,0.12);
}
a{
    color:white;
    text-decoration:none;
    font-weight:bold;
}
.btn{
    padding:8px 14px;
    border-radius:8px;
    border:none;
    cursor:pointer;
    font-weight:600;
}
.edit{
    background:#ffc107;
    color:black;
}
.delete{
    background:#ff4d6d;
    color:white;
}
.toplinks{
    text-align:center;
    margin-top:25px;
}
.toplinks a{
    display:inline-block;
    margin:10px;
    padding:10px 18px;
    border-radius:10px;
    background:#00b4d8;
}
.toplinks a:hover{
    background:#0096c7;
}
</style>

</head>
<body>

<div class="header">🏏 CRICKET PLAYER PERFORMANCE SYSTEM</div>

<div class="container">
    <h2 style="text-align:center;color:#90e0ef;">📋 Player List</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Role</th>
            <th>Matches</th>
            <th>Runs</th>
            <th>Wickets</th>

            <% if("admin".equals(role)){ %>
                <th>Actions</th>
            <% } %>
        </tr>

        <%
            if (players != null && !players.isEmpty()) {
                for (CricketPlayer p : players) {
        %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getName() %></td>
            <td><%= p.getRole() %></td>
            <td><%= p.getMatches() %></td>
            <td><%= p.getRuns() %></td>
            <td><%= p.getWickets() %></td>

            <% if("admin".equals(role)){ %>
            <td>
                <!-- EDIT -->
                <form action="edit-player" method="get" style="display:inline;">
                    <input type="hidden" name="id" value="<%= p.getId() %>">
                    <button type="submit" class="btn edit">✏ Edit</button>
                </form>

                <!-- DELETE -->
                <form action="delete-player" method="post" style="display:inline;">
                    <input type="hidden" name="id" value="<%= p.getId() %>">
                    <button type="submit" class="btn delete"
                        onclick="return confirm('Are you sure to delete?')">🗑 Delete</button>
                </form>
            </td>
            <% } %>

        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="7">⚠ No Players Found</td>
        </tr>
        <% } %>

    </table>

    <div class="toplinks">
        <% if("admin".equals(role)){ %>
            <a href="add-player">➕ Add Player</a>
        <% } %>
        <a href="logout">🚪 Logout</a>
    </div>

</div>

</body>
</html>
