<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Volunteer Registration</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body{
    min-height:100vh;
    background:
        linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.45)),
        url('<%=request.getContextPath()%>/image/Neura.png')
        no-repeat center center fixed;
    background-size:cover;
    display:flex;
}
     
        

        .form-card {
            width: 100%;
            max-width: 460px;
            padding: 32px;
            background: white;
            border-radius: 14px;
            box-shadow: 0 12px 28px rgba(0,0,0,0.12);
            animation: fadeIn 0.6s ease-in;
        }

        .form-card h2 {
            font-weight: 600;
            margin-bottom: 22px;
            text-align: center;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(12px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<div class="form-card">

    <h2>🤝 Volunteer Registration</h2>

    <% String msg = request.getParameter("msg"); %>
    <% if (msg != null) { %>
        <div class="alert alert-<%= "success".equals(msg) ? "success" : "danger" %> alert-dismissible fade show">
            <%= "success".equals(msg) ? "Registration successful! Please login." :
                "exists".equals(msg) ? "Email already exists! Please login." :
                "Something went wrong. Try again." %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <form action="<%=request.getContextPath()%>/register-volunteer" method="post">

        <div class="mb-3">
            <label class="form-label">Full Name</label>
            <input type="text" name="name" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Email Address</label>
            <input type="email" name="email" class="form-control" required>
        </div>

        <div class="mb-4">
            <label class="form-label">Password</label>
            <input type="password" name="password" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-primary w-100">
            Register
        </button>
    </form>

    <p class="mt-3 text-center">
        Already have an account?
        <a href="<%=request.getContextPath()%>/login.jsp">Login here</a>
    </p>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
