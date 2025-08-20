<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="header.jsp" %> 
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Profile</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            padding: 50px;
            margin: 0;
            min-height: 100vh;
        }

        h1 {
            text-align: center;
            color: #fff;
            margin-bottom: 30px;
            font-size: 30px;
            letter-spacing: 1px;
        }

        /* Wrapper for inline layout */
        .wrapper {
            display: flex;
            justify-content: center;
            align-items: flex-start;
            gap: 30px;
        }

        form {
            width: 320px;
            padding: 20px;
            background: rgba(255,255,255,0.95);
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.15);
            transition: transform 0.3s ease;
        }

        form:hover {
            transform: translateY(-3px);
        }

        label {
            font-weight: bold;
            font-size: 15px;
            color: #333;
        }

        select {
            width: 100%;
            padding: 12px;
            margin-top: 12px;
            margin-bottom: 15px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 8px;
            outline: none;
            background: #fafafa;
            transition: border 0.3s ease, box-shadow 0.3s ease;
        }

        select:focus {
            border-color: #667eea;
            box-shadow: 0 0 6px rgba(102,126,234,0.6);
            background: #fff;
        }

        .profile-container {
            width: 380px;
            padding: 30px;
            background: rgba(255,255,255,0.97);
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
            text-align: center;
            transition: transform 0.3s ease;
        }

        .profile-container:hover {
            transform: translateY(-5px);
        }

        .avatar {
            width: 90px;
            height: 90px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            font-weight: bold;
            margin: 0 auto 20px auto;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .profile-container h3 {
            margin: 15px 0 5px 0;
            color: #444;
            font-size: 18px;
            border-bottom: 1px solid #eee;
            padding-bottom: 5px;
        }

        .profile-container p {
            font-size: 17px;
            color: #222;
            margin-bottom: 15px;
            padding: 8px;
            background: #f9f9f9;
            border-radius: 8px;
            transition: background 0.3s ease;
        }

        .profile-container p:hover {
            background: #f1f1f1;
        }

        .empty-msg {
            text-align:center;
            color: gray;
            font-style: italic;
        }
    </style>
</head>
<body>

    <h1> Profile </h1>

    <div class="wrapper">
        <form action="getUser" id="userForm" method="post">
            <label for="name"><strong>Select User:</strong></label>
            <select name="id" id="id" onchange="document.getElementById('userForm').submit();">
                <option value="">-- Select User --</option>
                <c:forEach items="${allData}" var="emp">
                    <option value="${emp.id}" ${data.id == emp.id ? 'selected' : ''}>
                        ${emp.name}
                    </option>
                </c:forEach>
            </select>
        </form>


        <div class="profile-container">
            <c:if test="${not empty data}">

                <h3>ID:</h3>
                <p>${data.id}</p>

                <h3>Name:</h3>
                <p>${data.name}</p>

                <h3>Salary:</h3>
                <p>${data.salary}</p>
            </c:if>

            <c:if test="${empty data}">
                <p class="empty-msg">Please select a user to view profile.</p>
            </c:if>
        </div>
    </div>

</body>
</html>
