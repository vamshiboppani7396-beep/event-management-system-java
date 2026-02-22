<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.cems.entity.User" %>

<!DOCTYPE html>
<html>
<head>
<title>Admin | View Volunteers</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">
      

<style>
body{
    background: url('<%=request.getContextPath()%>/image/Neura.png')
                no-repeat center center fixed;
    background-size: cover;
    min-height:100vh;
    display:flex;
}

.container {
    margin-top: 50px;
}
.card {
    border-radius: 10px;
}
</style>
</head>

<body>

<div class="container">

    <div class="card shadow p-4">
        <h3 class="text-center mb-4">🤝 Volunteer List</h3>

        <table class="table table-bordered table-striped text-center">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                </tr>
            </thead>

            <tbody>
            <%
                List<User> volunteers =
                    (List<User>) request.getAttribute("volunteers");

                if (volunteers != null && !volunteers.isEmpty()) {
                    for (User v : volunteers) {
            %>
                <tr>
                    <td><%= v.getId() %></td>
                    <td><%= v.getName() %></td>
                    <td><%= v.getEmail() %></td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="3" class="text-muted">
                        No volunteers found
                    </td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>

        <div class="text-center mt-3">
            <a href="<%=request.getContextPath()%>/admin/dashboard.jsp"
               class="btn btn-secondary">
               ⬅ Back to Dashboard
            </a>
        </div>

    </div>

</div>

</body>
</html>
