<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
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
    .msg{
    color:red;
    }
</style>

</head>
<body>

<div class="form-container">
    <h2>New Registration</h2>

    <form action="addUserF" method="post">
        <input type="text" placeholder="Enter Your name" name="name" required />
        <input type="text" placeholder="Enter Your salary" name="salary" required />
        <input type="text" placeholder="Enter Your username" name="userName" required />
        <span class="msg">please remember your UserName</span>
        <input type="submit" value="Add User" />
    </form>

</div>

</body>
</html>
