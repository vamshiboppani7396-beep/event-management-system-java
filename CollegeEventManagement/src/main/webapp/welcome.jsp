<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Welcome – NEURA 2026</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:"Segoe UI", Arial, sans-serif;
}

body{
    height:100vh;
    background:
        linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.6)),
        url('<%=request.getContextPath()%>/image/welcomNEURA.png');
    background-repeat:no-repeat;
    background-position:center;
    background-size:cover;     /* ✅ FULL DISPLAY */
    color:white;
    overflow:hidden;
}

/* ===== TOP BAR ===== */
.top-bar{
    position:fixed;
    top:20px;
    right:30px;
    display:flex;
    gap:15px;
    z-index:10;
}

.top-bar a{
    padding:10px 24px;
    border-radius:30px;
    text-decoration:none;
    font-weight:600;
    font-size:14px;
    transition:0.3s ease;
}

/* Login */
.login-btn{
    background:#198754;
    color:white;
}

.login-btn:hover{
    background:#157347;
}

/* Register */
.register-btn{
    border:2px solid white;
    color:white;
}

.register-btn:hover{
    background:white;
    color:black;
}

/* ===== CENTER CONTENT ===== */
.center-content{
    height:100vh;
    display:flex;
    flex-direction:column;
    align-items:center;
    justify-content:center;
    text-align:center;
    padding:40px;
}

.title{
    font-size:56px;
    font-weight:800;
    letter-spacing:3px;
}

.subtitle{
    font-size:22px;
    margin-top:10px;
    opacity:0.9;
}

.tagline{
    margin-top:30px;
    font-size:16px;
    opacity:0.85;
}
</style>
</head>

<body>

<!-- 🔝 TOP BUTTONS -->
<div class="top-bar">
    <a href="<%=request.getContextPath()%>/login.jsp" class="login-btn">🔐 Login</a>
    <a href="<%=request.getContextPath()%>/student/register" class="register-btn">🎓 Student</a>
    <a href="<%=request.getContextPath()%>/volunteer/register" class="register-btn">🙋 Volunteer</a>
</div>

<!-- 🎯 CENTER TEXT -->
<div class="center-content">
    <div class="title">NEURA 2026</div>
    <div class="subtitle">National Level Technical Symposium</div>

    <div class="tagline">
        Artificial Intelligence • Machine Learning • Innovation
    </div>
</div>

</body>
</html>