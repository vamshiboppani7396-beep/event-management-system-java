<%@ page import="java.util.*,com.cems.entity.Event" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="student-header.jsp" %>

<!DOCTYPE html>
<html>
<head>
<title>All Events</title>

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
    color: #fff;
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

    <h3 class="mb-4 text-center">📋 All Events</h3>

    <table class="table table-bordered table-hover align-middle">
        <thead>
            <tr class="text-center">
                <th>Title</th>
                <th>Date</th>
                <th style="width:180px;">Action</th>
            </tr>
        </thead>
        <tbody>

<%
List<Event> events = (List<Event>) request.getAttribute("events");
List<Integer> registered =
    (List<Integer>) request.getAttribute("registeredEventIds");

if (registered == null) registered = new ArrayList<>();

if (events != null && !events.isEmpty()) {
    for (Event e : events) {
%>
        <tr>
            <td><%= e.getTitle() %></td>
            <td><%= e.getEventDate() %></td>
            <td class="text-center">
                <% if (registered.contains(e.getId())) { %>
                    <span class="badge bg-success">Registered</span>
                <% } else { %>
                    <form action="registerEvent" method="post" class="d-inline">
                        <input type="hidden" name="eventId" value="<%= e.getId() %>">
                        <button class="btn btn-sm btn-primary">
                            Register
                        </button>
                    </form>
                <% } %>
            </td>
        </tr>
<%
    }
} else {
%>
        <tr>
            <td colspan="3" class="text-center text-light">
                No events available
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