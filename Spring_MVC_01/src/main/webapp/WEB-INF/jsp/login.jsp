<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>


<html>
<head>
<meta charset="UTF-8">
<title>Employee Management - Login</title>

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .login-container {
        background: rgba(255, 255, 255, 0.97);
        padding: 40px 35px;
        border-radius: 20px;
        box-shadow: 0px 10px 30px rgba(0,0,0,0.4);
        width: 380px;
        text-align: center;
        backdrop-filter: blur(15px);
        animation: fadeIn 0.7s ease-in-out, float 3s ease-in-out infinite;
    }

    .logo {
        width: 70px;
        height: 70px;
        margin-bottom: 15px;
    }

    h2 {
        margin-bottom: 25px;
        color: #1a1a1a;
        font-weight: 700;
        font-size: 24px;
    }

    input[type="text"], input[type="password"] {
        width: 100%;
        padding: 12px 15px;
        margin: 10px 0;
        border: 1px solid #ccc;
        border-radius: 8px;
        box-sizing: border-box;
        font-size: 14px;
        transition: all 0.3s ease;
        background: #f9f9f9;
    }

    input[type="text"]:focus, input[type="password"]:focus {
        outline: none;
        border-color: #00b4db;
        box-shadow: 0 0 8px rgba(0,180,219,0.8);
        background: white;
    }

    input[type="submit"] {
        width: 100%;
        background: linear-gradient(90deg, #00b4db, #0083b0, #00b4db);
        background-size: 300% 100%;
        color: white;
        padding: 12px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-size: 15px;
        font-weight: 500;
        letter-spacing: 0.5px;
        transition: transform 0.2s ease;
        animation: gradientMove 4s linear infinite;
    }

    input[type="submit"]:hover {
        transform: scale(1.03);
        box-shadow: 0px 5px 15px rgba(0,180,219,0.6);
    }

    .note {
        margin-top: 15px;
        font-size: 13px;
        color: gray;
    }

    .eMsg {
        margin-top: 15px;
        font-size: 13px;
        color: red;
        font-weight: bold;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    @keyframes float {
        0%, 100% { transform: translateY(0); }
        50% { transform: translateY(-5px); }
    }

    @keyframes gradientMove {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }
</style>
</head>
<body onload="noBack();" onpageshow="if(event.persisted) noBack();" onunload="">

<div class="login-container">
    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="Logo" class="logo">
    <h2>Employee Management</h2>
    <form action="login_user" method="post">
        <input type="text" name="username" placeholder="Enter Username" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <input type="submit" value="Login">
    </form>
    <h3 class="eMsg">${eMsg}</h3>
    <p class="note">Please enter your credentials to continue</p>
	<p class="note"><a href="insertF">New Register</a></p>
</div>

<script>
    window.history.forward();
    function noBack() { window.history.forward(); }
</script>


</body>
</html>
