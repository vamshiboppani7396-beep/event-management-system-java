<%@ page import="java.util.*, com.cems.entity.VolunteerEvent" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Volunteer Requests</title>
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

<body class="bg-light">

<div class="container mt-5">
    <h2 class="mb-4 text-center">Pending Volunteer Requests</h2>

    <%
        List<VolunteerEvent> requests =
            (List<VolunteerEvent>) request.getAttribute("requests");
    %>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Volunteer Name</th>
                <th>Email</th>
                <th>Event Name</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
        <%
            if (requests == null || requests.isEmpty()) {
        %>
            <tr>
                <td colspan="6" class="text-center text-danger">
                    No pending volunteer requests found
                </td>
            </tr>
        <%
            } else {
                for (VolunteerEvent ve : requests) {
        %>
            <tr>
                <td><%= ve.getId() %></td>
                <td><%= ve.getVolunteer().getName() %></td>
                <td><%= ve.getVolunteer().getEmail() %></td>
                <td><%= ve.getEvent().getTitle() %></td>
                <td>
                    <span class="badge bg-warning text-dark">
                        <%= ve.getStatus() %>
                    </span>
                </td>
                <td>
    <!-- Approve button -->
    <form action="<%= request.getContextPath() %>/coordinator/approve-volunteer" method="post" style="display:inline;">
        <input type="hidden" name="id" value="<%= ve.getId() %>">
        <input type="hidden" name="action" value="APPROVE">
        <button type="submit" class="btn btn-success btn-sm">Approve</button>
    </form>

    <!-- Reject button -->
    <form action="<%= request.getContextPath() %>/coordinator/approve-volunteer" method="post" style="display:inline;">
        <input type="hidden" name="id" value="<%= ve.getId() %>">
        <input type="hidden" name="action" value="REJECT">
        <button type="submit" class="btn btn-danger btn-sm">Reject</button>
    </form>
</td>
            </tr>
        <%
                }
            }
        %>
        </tbody>
    </table>
</div>

</body>
</html>
