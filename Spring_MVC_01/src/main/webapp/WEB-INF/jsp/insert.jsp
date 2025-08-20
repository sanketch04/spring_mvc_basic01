<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ include file="header.jsp" %> 
<html>
<head>
<meta charset="UTF-8">
<title>Add Employee</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #eef2f7;
        padding: 40px;
    }

    .form-container {
        background-color: #fff;
        padding: 30px;
        margin: auto;
        width: 400px;
        border-radius: 10px;
        box-shadow: 0 0 12px rgba(0, 0, 0, 0.1);
        text-align: center;
    }

    h2 {
        margin-bottom: 20px;
        color: #333;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 5px;
    }

    input[type="submit"] {
        width: 100%;
        background-color: #28a745;
        color: white;
        padding: 12px;
        border: none;
        border-radius: 5px;
        font-weight: bold;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background-color: #218838;
    }

    .message {
        margin-top: 20px;
        font-weight: bold;
        padding: 10px;
        border-radius: 5px;
    }

    .success {
        background-color: #d4edda;
        color: #155724;
    }

    .error {
        background-color: #f8d7da;
        color: #721c24;
    }
</style>

</head>
<body>

<div class="form-container">
    <h2>Add New Employee</h2>

    <form action="addUser" method="get">
    
         <input type="text" placeholder="Enter Your id" name="id" required />
        <input type="text" placeholder="Enter Your username" name="username" required />
        <input type="text" placeholder="Enter Your Name" name="name" required />
        <input type="text" placeholder="Enter Your Salary" name="salary" required />
        <input type="submit" value="Add User" />
    </form>

        <div class="message success">${sMsg}</div>
 

        <div class="message error">${eMsg}</div>
</div>

</body>
</html>
