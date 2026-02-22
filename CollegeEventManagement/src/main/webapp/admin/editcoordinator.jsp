<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cems.entity.User" %>

<%
    User coordinator = (User) request.getAttribute("coordinator");
    if (coordinator == null) {
        response.sendRedirect(request.getContextPath() + "/admin/viewcoordinators");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Coordinator</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            min-height: 100vh;
            background:
                linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.45)),
                url('<%=request.getContextPath()%>/image/Neura.png')
                no-repeat center center fixed;
            background-size: cover;
        }

        .container {
            margin-top: 40px;
            background: rgba(255,255,255,0.95);
            padding: 25px;
            border-radius: 12px;
        }
    </style>
</head>
<body>

<div class="container mt-4">
    <h2 class="mb-3">✏️ Edit Coordinator</h2>

    <form action="<%= request.getContextPath() %>/admin/updateCoordinator" method="post"
          class="p-4 border rounded shadow-sm bg-light">
        <input type="hidden" name="id" value="<%= coordinator.getId() %>">

        <div class="mb-3">
            <label for="name" class="form-label">Name</label>
            <input type="text" id="name" name="name" value="<%= coordinator.getName() %>"
                   class="form-control" required>
        </div>

        <div class="mb-3">
            <label for="email" class="form-label">Email</label>
            <input type="email" id="email" name="email" value="<%= coordinator.getEmail() %>"
                   class="form-control" required>
        </div>

        <button type="submit" class="btn btn-success">Update Coordinator</button>
        <a href="<%= request.getContextPath() %>/admin/viewcoordinators" class="btn btn-secondary ms-2">
            Cancel
        </a>
    </form>
</div>

</body>
</html>
