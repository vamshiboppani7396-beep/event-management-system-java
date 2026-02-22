<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.cems.entity.User" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Coordinators</title>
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
    <h2 class="mb-3">👥 Coordinators</h2>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<User> list = (List<User>) request.getAttribute("coordinators");
            if (list != null && !list.isEmpty()) {
                for (User u : list) {
        %>
        <tr>
            <td><%= u.getId() %></td>
            <td><%= u.getName() %></td>
            <td><%= u.getEmail() %></td>
            <td>
                <a href="<%= request.getContextPath() %>/admin/editcoordinator?id=<%= u.getId() %>"
                   class="btn btn-primary btn-sm me-1">Edit</a>

                <a href="<%= request.getContextPath() %>/admin/deleteCoordinator?id=<%= u.getId() %>"
                   class="btn btn-danger btn-sm"
                   onclick="return confirm('Delete this coordinator?')">Delete</a>
            </td>
        </tr>
        <% } } else { %>
        <tr>
            <td colspan="4" class="text-center text-muted">No Coordinators Found</td>
        </tr>
        <% } %>
        </tbody>
    </table>

    <a href="<%= request.getContextPath() %>/admin/dashboard" class="btn btn-secondary">
        ⬅ Back to Dashboard
    </a>
</div>

</body>
</html>
