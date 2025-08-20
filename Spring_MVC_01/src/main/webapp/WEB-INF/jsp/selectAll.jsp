<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="header.jsp" %> 

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Records</title>

<!-- Font Awesome CDN -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f9;
        padding: 40px;
    }

    h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #333;
    }

    table {
        width: 80%;
        margin: auto;
        border-collapse: collapse;
        background-color: #fff;
        box-shadow: 0 0 12px rgba(0, 0, 0, 0.1);
    }

    th, td {
        padding: 15px;
        border-bottom: 1px solid #ddd;
        text-align: center;
    }

    th {
        background-color: #007bff;
        color: white;
    }


    form {
        display: inline;
    }

    .btn {
        background-color: #007bff;
        color: white;
        padding: 6px 12px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-weight: bold;
    }

    .btn:hover {
        background-color: #0056b3;
    }

    .btn.delete {
        background-color: #dc3545;
    }

    .btn.delete:hover {
        background-color: #a71d2a;
    }
</style>

</head>
<body>

<h2>Employee Records</h2>

<table>
    <tr>
        <th>Id</th>
        <th>Name</th>
        <th>Salary</th>
        <th>Options</th>
    </tr>
    
    <c:forEach var="data" items="${data}">
        <tr>
            <td>${data.id}</td>
            <td>${data.name}</td>
            <td>${data.salary}</td>
            <td>
    	<form method="get" action="editAll">
        <input type="hidden" name="id" value="${data.id}" />
        <button type="submit" class="btn">
            <i class="fas fa-edit"></i> Edit
        </button>
    </form>

    <form method="get" action="deleteUser" style="margin-left: 5px;">
        <input type="hidden" name="id" value="${data.id}" />
        <button type="submit" class="btn delete">
            <i class="fas fa-trash-alt"></i> Delete
        </button>
    </form>
</td>

        </tr>
    </c:forEach>
</table>

</body>
</html>
