<%@ page import="java.util.*,com.cems.entity.Registration" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="student-header.jsp" %>

<!DOCTYPE html>
<html>
<head>
<title>My Registered Events</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* ===== BACKGROUND ===== */
body {
    background:
        linear-gradient(rgba(0,0,0,0.55), rgba(0,0,0,0.55)),
        url('<%=request.getContextPath()%>/image/Neura.png')
        no-repeat center center fixed;
    background-size: cover;
    min-height: 100vh;
}

/* ===== GLASS CONTAINER ===== */
.glass-container {
    margin-top: 40px;
    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(12px);
    padding: 30px;
    border-radius: 16px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.4);
}

/* ===== TABLE ===== */
.table {
    color: #ffffff;
}

.table thead {
    background: rgba(0,0,0,0.6);
}

.table tbody tr {
    background: rgba(255,255,255,0.08);
}

.table tbody tr:hover {
    background: rgba(255,255,255,0.15);
}

h3 {
    color: #ffffff;
}
</style>

</head>
<body>

<div class="container glass-container">

    <h3 class="mb-4 text-center">✅ My Registered Events</h3>

    <table class="table table-bordered table-hover align-middle">
        <thead>
            <tr class="text-center">
                <th>Event</th>
                <th>Date</th>
                <th>Status</th>
            </tr>
        </thead>

        <tbody>
<%
List<Registration> list =
    (List<Registration>) request.getAttribute("registrations");

if (list != null && !list.isEmpty()) {
    for (Registration r : list) {
%>
            <tr>
                <td><%= r.getEvent().getTitle() %></td>
                <td><%= r.getEvent().getEventDate() %></td>
                <td class="text-center">
                    <% if ("APPROVED".equals(r.getStatus().toString())) { %>
                        <span class="badge bg-success">Approved</span>
                    <% } else { %>
                        <span class="badge bg-warning text-dark">Pending</span>
                    <% } %>
                </td>
            </tr>
<%
    }
} else {
%>
            <tr>
                <td colspan="3" class="text-center text-light">
                    No registrations found
                </td>
            </tr>
<%
}
%>
        </tbody>
    </table>

    <a href="dashboard" class="btn btn-secondary mt-3">⬅ Back</a>

</div>

</body>
</html>