<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
 <%@ include file="header.jsp" %> 
<head>
<meta charset="UTF-8">
<title>Select User</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f4;
        padding: 40px;
    }

    form {
        background-color: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
        width: 400px;
        margin: auto;
        text-align: center;
    }

    input[type="text"] {
        width: 90%;
        padding: 10px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 5px;
    }

    input[type="submit"] {
        background-color: #007BFF;
        color: white;
        padding: 10px 20px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-weight: bold;
        width: 90%;
    }

    input[type="submit"]:hover {
        background-color: #0056b3;
    }

    .result {
        text-align: center;
        margin-top: 30px;
        font-size: 18px;
        color: #333;
    }

    .result h1 {
        margin: 10px 0;
    }
     #selectForm {
        width: 350px;
        margin: 100px auto;
        padding: 30px;
        background-color: #ffffff;
        border-radius: 10px;
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
        text-align: center;
        font-family: Arial, sans-serif;
    }

    #selectForm input[type="text"] {
        width: 90%;
        padding: 10px;
        margin: 15px 0;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 16px;
    }

    #selectForm input[type="submit"] {
        width: 90%;
        padding: 10px;
        background-color: #007BFF;
        color: white;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    #selectForm input[type="submit"]:hover {
        background-color: #0056b3;
    }
</style>

</head>
<body>


<form action="selectUser">
	<input type="text" placeholder="Enter ID" name="id"><br>
	<input type="submit" value="Select">
</form>

<h1>${data}</h1>

</body>
</html>
