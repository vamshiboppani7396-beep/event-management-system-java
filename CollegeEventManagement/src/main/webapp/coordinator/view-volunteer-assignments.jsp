<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.cems.entity.VolunteerEvent" %>

<!DOCTYPE html>
<html>
<head>
    <title>Volunteer Assignments</title>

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
        
        .status-PENDING { color: #ffc107; font-weight: bold; }
        .status-APPROVED { color: #28a745; font-weight: bold; }
        .status-REJECTED { color: #dc3545; font-weight: bold; }
        .status-REMOVED { color: #6c757d; font-weight: bold; }
    </style>
</head>

<body>

<div class="container mt-5">

    <h3 class="mb-4 text-center">Volunteer – Event Assignments</h3>

    <table class="table table-bordered table-striped shadow">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Volunteer</th>
                <th>Event</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
        <%
            List<VolunteerEvent> assignments =
                (List<VolunteerEvent>) request.getAttribute("assignments");

            if (assignments != null && !assignments.isEmpty()) {
                for (VolunteerEvent v : assignments) {
        %>
            <tr>
                <td><%= v.getId() %></td>
                <td><%= v.getVolunteer().getName() %></td>
                <td><%= v.getEvent().getTitle() %></td>

                <!-- ENUM SAFE -->
                <td class="status-<%= v.getStatus().name() %>">
                    <%= v.getStatus().name() %>
                </td>

                <td>
                    <% if (v.getStatus() == VolunteerEvent.VolunteerStatus.PENDING) { %>
                        <a href="<%=request.getContextPath()%>/coordinator/assignment-action?id=<%=v.getId()%>&action=approve"
                           class="btn btn-success btn-sm">
                           Approve
                        </a>

                        <a href="<%=request.getContextPath()%>/coordinator/assignment-action?id=<%=v.getId()%>&action=reject"
                           class="btn btn-danger btn-sm">
                           Reject
                        </a>
                    <% } else { %>
                        <span class="text-muted">No Action</span>
                    <% } %>
                </td>
            </tr>
        <%
                }
            } else {
        %>
            <tr>
                <td colspan="5" class="text-center text-muted">
                    No Volunteer Assignments Found
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>

</div>

</body>
</html>
