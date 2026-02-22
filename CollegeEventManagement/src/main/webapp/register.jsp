<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String role = request.getParameter("role");
    if (role == null) role = "";
%>
<!DOCTYPE html>
<html>
<head>
<title>Register</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: #f4f6f9;
    font-family: "Segoe UI", Arial;
}
.container {
    width: 420px;
    margin: 60px auto;
    background: white;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 0 12px rgba(0,0,0,0.1);
}
</style>
</head>

<body>

<div class="container">
<h2 class="text-center mb-3">Register</h2>

<form method="post" action="<%=request.getContextPath()%>/register">

    <input class="form-control mb-2" type="text" name="name"
           placeholder="Full Name" required>

    <input class="form-control mb-2" type="email" name="email"
           placeholder="Email" required>

    <input class="form-control mb-2" type="password" name="password"
           placeholder="Password" required>

    <select class="form-select mb-3" name="role" required>
        <option value="">Select Role</option>
        <option value="STUDENT" <%= "STUDENT".equals(role) ? "selected" : "" %>>
            Student
        </option>
        <option value="VOLUNTEER" <%= "VOLUNTEER".equals(role) ? "selected" : "" %>>
            Volunteer
        </option>
    </select>

    <button class="btn btn-primary w-100">Register</button>
</form>

<p class="text-center mt-3">
Already registered?
<a href="<%=request.getContextPath()%>/login.jsp">Login</a>
</p>

</div>
</body>
</html>
