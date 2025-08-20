<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

 <%@ include file="header.jsp" %> 
 
<head>
<meta charset="UTF-8">
<title>Update Employee</title>

<!-- ✅ Internal CSS Styling -->
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f7fa;
        padding: 40px;
    }

    .form-container {
        background-color: #fff;
        width: 400px;
        margin: auto;
        padding: 30px;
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
        background-color: #ffc107;
        color: #333;
        padding: 12px;
        border: none;
        border-radius: 5px;
        font-weight: bold;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background-color: #e0a800;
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
    <h2>Update Employee</h2>
	
    <form action="updateUser" method="get">
        <input type="text" placeholder="Enter Your ID" name="id" required />
        <input type="text" placeholder="Enter Your Name" name="name" required />
        <input type="text" placeholder="Enter Your Salary" name="salary" required />
        <input type="submit" value="Update Employee" />
    </form>

    <!-- ✅ Display messages -->
    <c:if test="${not empty sMsg}">
        <div class="message success">${sMsg}</div>
    </c:if>

    <c:if test="${not empty eMsg}">
        <div class="message error">${eMsg}</div>
    </c:if>
</div>

</body>
</html>
