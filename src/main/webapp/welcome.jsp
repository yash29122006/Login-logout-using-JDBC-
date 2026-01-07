<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="javax.servlet.RequestDispatcher" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome</title>
    <style>
    	body {
            text-align: center;
            margin-top: 100px;
            font-family: Arial, sans-serif;
            background-color: #ffffff;
        }

        .box {
            display: inline-block;
            padding: 30px 60px;
            background-color: #E6E6E6; /* grey box */
            border: 1px solid black;
            border-radius: 8px;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            font-weight: bold;
            text-decoration: none;
            color: blue;
        }
    </style>
</head>
<body>

<%
    String user = (String) session.getAttribute("username");

    if (user == null) {
        request.setAttribute("error", "Session expired");
        RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
        rd.forward(request, response);
        return;
    }
%>

<div class="box">
    <h2>Welcome <%= user %></h2>
    <p>Login successful using JDBC</p>
    <a href="logout">Logout</a>
</div>

</body>
</html>
