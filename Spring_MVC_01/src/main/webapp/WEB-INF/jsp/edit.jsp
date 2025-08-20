<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>

<!-- ✅ Internal CSS Styling -->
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
    }

    h2 {
        text-align: center;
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
        background-color: #007bff;
        color: white;
        padding: 12px;
        border: none;
        border-radius: 5px;
        font-weight: bold;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background-color: #0056b3;
    }
</style>

</head>
<body>

<div class="form-container">
    <h2>Edit Employee</h2>

    <form action="editUser">
        <input type="text" disabled placeholder="Enter Your ID" name="id" value="${data.id}" required />
        <input type="text" placeholder="Enter Your Name" name="name" value="${data.name}" required />
        <input type="text" placeholder="Enter Your Salary" name="salary" value="${data.salary}" required />
        <input type="submit" value="Edit Employee" />
    </form>
</div>

</body>
</html>
