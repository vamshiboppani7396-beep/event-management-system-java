<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Login - NEURA 2026</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    background: url('<%=request.getContextPath()%>/image/Neura.png')
                no-repeat center center fixed;
    background-size: cover;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family:"Segoe UI", Arial, sans-serif;
}

/* Glass Login Box */
.box{
    width:380px;
    padding:35px;
    border-radius:15px;
    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);
    border:1px solid rgba(255,255,255,0.2);
    box-shadow:
        0 8px 32px rgba(0,0,0,0.4),
        0 0 40px rgba(0,198,255,0.25);
    text-align:center;
    color:white;

    /* Move box upward so NEURA is visible */
    transform: translateY(-80px);
}

.box h2{
    margin-bottom:25px;
    font-size:26px;
    letter-spacing:1px;
}

/* Input Fields */
input{
    width:100%;
    padding:12px;
    margin:10px 0;
    border:none;
    border-radius:8px;
    outline:none;
    background:rgba(255,255,255,0.15);
    color:white;
    font-size:14px;
}

input::placeholder{
    color:#ddd;
}

/* Login Button */
button{
    width:100%;
    padding:12px;
    margin-top:15px;
    border:none;
    border-radius:8px;
    background:linear-gradient(45deg,#00c6ff,#0072ff);
    color:white;
    font-size:15px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s ease;
}

button:hover{
    transform:scale(1.05);
    box-shadow:0 0 15px #00c6ff;
}

/* Footer */
.footer{
    margin-top:15px;
    font-size:13px;
    color:#ddd;
}

.footer a{
    color:#00c6ff;
    text-decoration:none;
}

.footer a:hover{
    text-decoration:underline;
}

/* Responsive */
@media(max-width:450px){
    .box{
        width:90%;
        padding:30px;
        transform: translateY(-60px);
    }
}
</style>
</head>

<body>

<div class="box">
    <h2>Welcome Back</h2>

    <form action="login" method="post">
        <input type="email" name="email" placeholder="Enter Email" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <button type="submit">Login</button>
    </form>

    <div class="footer">
        Forgot password? <a href="#">Reset</a>
    </div>
</div>

</body>
</html>