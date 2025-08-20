<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Employee Dashboard</title>

<!-- Google Fonts for a modern look -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet" />

<style>
    *, *::before, *::after {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: 'Inter', sans-serif;
        min-height: 100vh;
        display: flex;
        flex-direction: column;
        color: #333;
        line-height: 1.6;
        position: relative;
        overflow: hidden;
        background:
            linear-gradient(135deg, #e0f7fa, #ffe0b2), 
            repeating-linear-gradient(
                45deg,
                transparent,
                transparent 2px,
                rgba(255,255,255,0.05) 2px,
                rgba(255,255,255,0.05) 10px
            ),
            repeating-radial-gradient(
                circle,
                rgba(255,255,255,0.02),
                rgba(255,255,255,0.02) 10px,
                transparent 10px,
                transparent 20px
            );
        background-blend-mode: overlay, overlay, overlay;
        background-size: cover, 20px 20px, 40px 40px;
        background-position: center, top left, bottom right;
    }

    body::before {
        content: "";
        position: fixed;
        top: 0; left: 0;
        width: 100%; height: 100%;
        background-image: 
            radial-gradient(circle at 20% 30%, rgba(255,255,255,0.02), transparent 20px),
            radial-gradient(circle at 80% 70%, rgba(255,255,255,0.02), transparent 20px);
        background-repeat: repeat;
        background-size: 150px 150px;
        opacity: 0.6; 
        pointer-events: none; 
        z-index: -1;
    }

    header {
        padding: 30px 50px;
        text-align: center;
        background: rgba(255, 255, 255, 0.8);
        backdrop-filter: blur(8px);
        box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        position: sticky;
        top: 20px;
        z-index: 10;
        border-radius: 15px;
        margin: 20px;
    }

    header h1 {
        font-size: 2.2rem;
        font-weight: 700;
        background: linear-gradient(90deg, #6a11cb, #2575fc);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        letter-spacing: 1.5px;
    }

    .welcome {
        margin: 20px auto;
        max-width: 800px;
        text-align: center;
        font-size: 1.2rem;
        color: #444;
        font-weight: 500;
    }

    .dashboard {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        gap: 30px;
        padding: 40px 20px;
        max-width: 1200px;
        margin: 0 auto;
    }

    .card {
        background: rgba(255,255,255,0.2);
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        padding: 35px 25px;
        width: 240px;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255,255,255,0.3);
        transition: all 0.3s ease-in-out;
        display: flex;
        flex-direction: column;
        align-items: center;
        position: relative;
    }

    .card:hover {
        box-shadow: 0 12px 24px rgba(0,0,0,0.2);
    }

    .card a {
        display: flex;
        align-items: center;
        justify-content: center;
        text-decoration: none;
        padding: 15px 20px;
        width: 100%;
        font-size: 1.2rem;
        font-weight: 700;
        border-radius: 12px;
        color: #fff;
        box-shadow: 0 4px 8px rgba(0,0,0,0.15);
        text-shadow: 1px 1px 2px rgba(0,0,0,0.2);
        margin-top: 10px;
    }

    .card a.insert {
        background: linear-gradient(135deg, #a8edea, #fed6e3);
    }
    .card a.insert:hover {
        background: linear-gradient(135deg, #fbcbd8, #a8edea);
        box-shadow: 0 6px 12px rgba(0,0,0,0.2);
    }

    .card a.update {
        background: linear-gradient(135deg, #ffd6a5, #fdffb6);
    }
    .card a.update:hover {
        background: linear-gradient(135deg, #ffe066, #ffd6a5);
        box-shadow: 0 6px 12px rgba(0,0,0,0.2);
    }

    .card a.delete {
        background: linear-gradient(135deg, #fbc4ab, #f7797d);
    }
    .card a.delete:hover {
        background: linear-gradient(135deg, #f66b6b, #fbc4ab);
        box-shadow: 0 6px 12px rgba(0,0,0,0.2);
    }

    .card a.select {
        background: linear-gradient(135deg, #caffbf, #9bf6ff);
    }
    .card a.select:hover {
        background: linear-gradient(135deg, #9bf6ff, #caffbf);
        box-shadow: 0 6px 12px rgba(0,0,0,0.2);
    }

    .card a.viewAll {
        background: linear-gradient(135deg, #fdeb71, #f8cdda);
    }
    .card a.viewAll:hover {
        background: linear-gradient(135deg, #f8cdda, #fdeb71);
        box-shadow: 0 6px 12px rgba(0,0,0,0.2);
    }

    .card a.profile {
        background: linear-gradient(135deg, #d0f4de, #f0e68c);
    }
    .card a.profile:hover {
        background: linear-gradient(135deg, #f0e68c, #d0f4de);
        box-shadow: 0 6px 12px rgba(0,0,0,0.2);
    }

    /* Icon styles for buttons, larger for visibility */
    .card a span {
        margin-right: 12px;
        font-size: 1.5rem;
    }

    /* Responsiveness */
    @media(max-width: 768px) {
        header h1 {
            font-size: 1.8rem;
        }
        .welcome {
            font-size: 1rem;
        }
        .card {
            width: 180px;
            padding: 25px 20px;
        }
        .card a {
            font-size: 1rem;
        }
    }
    .logout{
    color:red;
    }
    .logout-btn {
    position: absolute;
    top: 20px;
    right: 30px;
    z-index: 20;
}

.logout-btn a {
    text-decoration: none;
    font-size: 1rem;
    font-weight: 600;
    color: white;
    background: linear-gradient(135deg, #ff6b6b, #ee5253);
    padding: 10px 18px;
    border-radius: 10px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    transition: 0.3s;
}

.logout-btn span {
    margin-right: 8px;
    font-size: 1.2rem;
}
    
</style>
</head>
<body onload="noBack();" onpageshow="if(event.persisted) noBack();" onunload="">

<div class="logout-btn">
    <a href="logout"><span>↩️</span> Logout</a>
</div>
<div class="welcome">
    Welcome <strong>${loggedUser}</strong>
</div>

<div class="dashboard">
    <div class="card">
        <a href="insert" class="insert"><span>➕</span> Add Employee</a>
    </div>
    <div class="card">
        <a href="update" class="update"><span>✏️</span> Update Employee</a>
    </div>
    <div class="card">
        <a href="delete" class="delete"><span>🗑️</span> Delete Employee</a>
    </div>
    <div class="card">
        <a href="select" class="select"><span>🔍</span> Select Employee</a>
    </div>
    <div class="card">
        <a href="selectAll" class="viewAll"><span>📋</span> View All Employees</a>
    </div>
    <div class="card">
        <a href="profile" class="profile"><span>👤</span> Profile</a>
    </div>
</div>

<script>
    window.history.forward();
    function noBack() { window.history.forward(); }
</script>

</body>
</html>