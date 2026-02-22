<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.cems.entity.VolunteerEvent" %>

<!DOCTYPE html>
<html>
<head>
<title>My Events</title>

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

<div class="container mt-5">
    <h4 class="text-center mb-4">My Approved Events</h4>

    <table class="table table-bordered text-center align-middle">
        <thead class="table-dark">
            <tr>
                <th>Event</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
        <%
            List<VolunteerEvent> events =
                (List<VolunteerEvent>) request.getAttribute("events");

            if (events != null && !events.isEmpty()) {
                for (VolunteerEvent ve : events) {
        %>
            <tr>
                <td><%= ve.getEvent().getTitle() %></td>
                <td>
                    <a href="<%=request.getContextPath()%>/volunteer/view-students?eventId=<%= ve.getEvent().getId() %>"
                       class="btn btn-info btn-sm">
                        View Students
                    </a>
                </td>
            </tr>
        <%
                }
            } else {
        %>
            <tr>
                <td colspan="2" class="text-muted">No approved events found</td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>

</body>
</html>