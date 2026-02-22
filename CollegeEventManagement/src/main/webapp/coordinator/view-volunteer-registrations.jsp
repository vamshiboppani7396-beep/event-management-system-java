<%@ page import="java.util.*, com.cems.entity.Registration" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Volunteer Registrations</title>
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
    <h3>Volunteer Registrations</h3>

    <!-- Display messages -->
    <%
        String msg = request.getParameter("msg");
        String error = request.getParameter("error");
        if ("updated".equals(msg)) {
    %>
        <div class="alert alert-success">Status updated successfully!</div>
    <%
        } else if ("invalid".equals(error)) {
    %>
        <div class="alert alert-danger">Invalid request!</div>
    <%
        }
    %>

    <table class="table table-hover table-bordered">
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
            List<Registration> volunteerRegs = (List<Registration>) request.getAttribute("volunteerRegs");
            if (volunteerRegs != null && !volunteerRegs.isEmpty()) {
                for (Registration r : volunteerRegs) {
                    String badgeClass = "bg-warning text-dark";
                    if ("APPROVED".equals(r.getStatus().toString())) badgeClass = "bg-success";
                    else if ("REJECTED".equals(r.getStatus().toString())) badgeClass = "bg-danger";
        %>
        <tr>
            <td><%= r.getId() %></td>
            <td><%= r.getUser().getName() %></td>
            <td><%= r.getEvent().getTitle() %></td>
            <td><span class="badge <%= badgeClass %>"><%= r.getStatus() %></span></td>
            <td>
  				<td>
					<%
   							 if (r.getStatus() == Registration.RegistrationStatus.PENDING) {
					%>
  					 <a href="approve-volunteer?id=<%= r.getId() %>&action=approve" class="btn btn-success btn-sm">Approve</a>
    				<a href="approve-volunteer?id=<%= r.getId() %>&action=reject" class="btn btn-danger btn-sm">Reject</a>
					<%
   					 }
				%>
		</td>
		</td>	
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="5" class="text-center">No Volunteer Registrations Found</td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>