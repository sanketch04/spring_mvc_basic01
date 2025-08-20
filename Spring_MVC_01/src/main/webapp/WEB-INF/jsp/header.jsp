<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
  response.setHeader("Cache-Control","no-cache, no-store, must-revalidate"); // HTTP 1.1
  response.setHeader("Pragma","no-cache"); // HTTP 1.0
  response.setDateHeader("Expires", 0);    // Proxies
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Management</title>
    <style>
        body { 
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f7fa;
        }

        header {
            background: linear-gradient(90deg, #6a11cb, #2575fc);
            color: white;
            padding: 12px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 10px rgba(0,0,0,0.15);
            position: sticky;
            top: 0;
            z-index: 1000;
            margin-bottom: 15px;  
        }

        header h2 {
            margin: 0;
            font-size: 1.6rem;
            font-weight: 700;
        }

        nav ul {
            list-style: none;
            margin: 0;
            padding: 0;
            display: flex;
            gap: 22px;
        }

        nav ul li a {
            text-decoration: none;
            color: white;
            font-size: 1rem;
            font-weight: 600;
            padding: 6px 12px;
            border-radius: 6px;
            transition: all 0.3s ease;
        }

        nav ul li a:hover {
            background: rgba(255, 255, 255, 0.15);
            color: #ffeb3b;
        }

        .welcome {
            font-size: 1rem;
            font-weight: 500;
            background: rgba(255, 255, 255, 0.15);
            padding: 5px 12px;
            border-radius: 20px;
        }
        .welcome strong {
            color: #ffeb3b;
        }
    </style>
</head>
<body>
<header>
    <h2>Employee Management</h2>

    <nav>
        <ul>
            <li><a href="home">Home</a></li>
            <li><a href="insert">Register</a></li>
            <li><a href="select">Select Employee</a></li>
            <li><a href="selectAll">View All</a></li>
            <li><a href="update">Update</a></li>
            <li><a href="profile">Profile</a></li>
            <li><a href="logout">Logout</a></li>
        </ul>
    </nav>

    <span class="welcome">Welcome <strong>${loggedUser}</strong></span>
</header>
</body>
</html>
