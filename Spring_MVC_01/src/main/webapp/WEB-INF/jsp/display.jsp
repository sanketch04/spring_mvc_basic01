<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ include file="header.jsp" %> 
<html>
<head>
<meta charset="UTF-8">
<title>Employee Details</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f4f8;
        padding: 40px;
        color: #333;
    }

    .container {
        background-color: #fff;
        width: 500px;
        margin: auto;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 0 12px rgba(0,0,0,0.1);
        text-align: center;
    }

    .message {
        font-weight: bold;
        padding: 10px;
        border-radius: 5px;
        margin-bottom: 20px;
    }

    .success {
        background-color: #d4edda;
        color: #155724;
    }

    .error {
        background-color: #f8d7da;
        color: #721c24;
    }

    h1 {
        font-size: 22px;
        margin: 10px 0;
    }
</style>

</head>
<body>

    <div class="container">

        <c:if test="${not empty sMsg}">
            <div class="message success">${sMsg}</div>
        </c:if>
        
        <c:if test="${not empty eMsg}">
            <div class="message error">${eMsg}</div>
        </c:if>

        <h1>Employee Id: ${data.id}</h1>
        <h1>Employee Name: ${data.name}</h1>
        <h1>Employee Salary: ${data.salary}</h1>
    </div>

</body>
</html>
