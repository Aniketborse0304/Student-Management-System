<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

    body {
        height: 100vh;
        margin: 0;
        font-family: 'Segoe UI', sans-serif;

        /* Premium Black Background */
        background: radial-gradient(circle at 20% 20%, #1a1a1a, #000000 70%),
                    radial-gradient(circle at 80% 80%, #111, #000 70%);

        display: flex;
        justify-content: center;
        align-items: center;
        overflow: hidden;
        position: relative;
    }

    /* Animated glowing particles */
    body::before {
        content: "";
        position: absolute;
        width: 200%;
        height: 200%;
        background: 
            radial-gradient(circle, rgba(0,255,255,0.08) 2px, transparent 2px),
            radial-gradient(circle, rgba(255,0,255,0.06) 2px, transparent 2px);
        background-size: 80px 80px;
        animation: moveBg 20s linear infinite;
        z-index: -1;
    }

    @keyframes moveBg {
        from { transform: translate(0,0); }
        to { transform: translate(-100px, -100px); }
    }

    .login-container {
        width: 380px;
    }

    /* Glass Card */
    .card-custom {
        backdrop-filter: blur(18px);
        background: rgba(255, 255, 255, 0.08);
        border-radius: 20px;
        padding: 35px;
        border: 1px solid rgba(255,255,255,0.15);
        box-shadow: 0 8px 32px rgba(0,0,0,0.6);
        color: white;
        transition: 0.3s;
        animation: float 4s ease-in-out infinite;
    }

    .card-custom:hover {
        transform: translateY(-5px);
        box-shadow: 0 12px 40px rgba(0,255,255,0.3);
    }

    /* Floating Effect */
    @keyframes float {
        0% { transform: translateY(0px); }
        50% { transform: translateY(-8px); }
        100% { transform: translateY(0px); }
    }

    .card-custom h3 {
        color: #00ffff;
        text-shadow: 0 0 12px #00ffff;
        font-weight: 600;
    }

    .form-control {
        background: rgba(255,255,255,0.1);
        border: none;
        border-radius: 10px;
        color: #fff;
        padding: 12px;
        transition: 0.3s;
    }

    .form-control:focus {
        background: rgba(255,255,255,0.15);
        box-shadow: 0 0 10px cyan;
        border: none;
        color: #fff;
    }

    .form-control::placeholder {
        color: #ccc;
    }

    /* Glow Button */
    .btn-custom {
        background: linear-gradient(90deg, #00ffff, #00bcd4);
        color: black;
        font-weight: bold;
        border-radius: 10px;
        border: none;
        transition: 0.3s;
        box-shadow: 0 0 10px #00ffff;
    }

    .btn-custom:hover {
        background: linear-gradient(90deg, #00e5ff, #00acc1);
        box-shadow: 0 0 20px #00ffff;
        transform: scale(1.05);
    }

    /* Error Message */
    .alert-custom {
        background: rgba(255, 0, 0, 0.15);
        border-left: 5px solid #ff4d4d;
        padding: 10px;
        color: #ff8080;
        border-radius: 8px;
        text-align: center;
        font-weight: 600;
        margin-bottom: 15px;
        animation: fadeIn 0.5s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-10px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .footer-text {
        color: #aaa;
        text-align: center;
        margin-top: 15px;
        font-size: 14px;
    }

</style>

</head>

<body>

<div class="login-container">

    <div class="card-custom">

        <!-- Error Message -->
        <c:if test="${not empty login_fail}">
            <div class="alert-custom">
                ⚠ ${login_fail}
            </div>
        </c:if>

        <h3 class="text-center mb-4">Login</h3>

        <form action="login" method="post">

            <div class="mb-3">
                <input type="text" name="username"
                       class="form-control form-control-lg"
                       placeholder="👤 Enter Username" required>
            </div>

            <div class="mb-4">
                <input type="password" name="password"
                       class="form-control form-control-lg"
                       placeholder="🔒 Enter Password" required>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-custom btn-lg">
                    Login
                </button>
            </div>

        </form>

     <!--    <p class="footer-text">Secure Login System 🔐</p>   -->

    </div>

</div>

</body>
</html>