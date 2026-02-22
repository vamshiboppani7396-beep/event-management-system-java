<%@ page import="java.util.*, com.cems.entity.Registration" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Registrations</title>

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

<div class="container">

    <h3 class="mb-3 text-center">Student Registrations</h3>

    <!-- Success / Error Messages -->
    <%
        String msg = request.getParameter("msg");
        String error = request.getParameter("error");

        if ("updated".equals(msg)) {
    %>
        <div class="alert alert-success">Registration status updated successfully.</div>
    <%
        }
        if ("alreadyProcessed".equals(error)) {
    %>
        <div class="alert alert-warning">This registration has already been processed.</div>
    <%
        }
        if ("invalid".equals(error)) {
    %>
        <div class="alert alert-danger">Invalid request.</div>
    <%
        }
    %>

    <table class="table table-hover table-bordered align-middle shadow-sm">
        <thead class="table-dark text-center">
        <tr>
            <th>ID</th>
            <th>Student</th>
            <th>Event</th>
            <th>Status</th>
            <th width="220">Action</th>
        </tr>
        </thead>

        <tbody>
        <%
            List<Registration> studentRegs =
                (List<Registration>) request.getAttribute("studentRegs");

            if (studentRegs != null && !studentRegs.isEmpty()) {
                for (Registration r : studentRegs) {

                    String badgeClass = "bg-warning text-dark";
                    if (r.getStatus() == Registration.RegistrationStatus.APPROVED)
                        badgeClass = "bg-success";
                    else if (r.getStatus() == Registration.RegistrationStatus.REJECTED)
                        badgeClass = "bg-danger";
        %>
        <tr class="text-center">
            <td><%= r.getId() %></td>
            <td><%= r.getUser().getName() %></td>
            <td><%= r.getEvent().getTitle() %></td>

            <td>
                <span class="badge <%= badgeClass %>">
                    <%= r.getStatus() %>
                </span>
            </td>

            <td>
            <%
                if (r.getStatus() == Registration.RegistrationStatus.PENDING) {
            %>
                <!-- APPROVE -->
                <form action="<%=request.getContextPath()%>/coordinator/update-student-registration"
                      method="post" style="display:inline;">
                    <input type="hidden" name="id" value="<%= r.getId() %>">
                    <input type="hidden" name="status" value="APPROVED">
                    <button type="submit"
                            class="btn btn-success btn-sm"
                            onclick="return confirm('Approve this registration?');">
                        Approve
                    </button>
                </form>

                <!-- REJECT -->
                <form action="<%=request.getContextPath()%>/coordinator/update-student-registration"
                      method="post" style="display:inline;">
                    <input type="hidden" name="id" value="<%= r.getId() %>">
                    <input type="hidden" name="status" value="REJECTED">
                    <button type="submit"
                            class="btn btn-danger btn-sm"
                            onclick="return confirm('Reject this registration?');">
                        Reject
                    </button>
                </form>
            <%
                } else if (r.getStatus() == Registration.RegistrationStatus.APPROVED) {
            %>
                <span class="text-success fw-bold">Approved ✔</span>
            <%
                } else {
            %>
                <span class="text-danger fw-bold">Rejected ✖</span>
            <%
                }
            %>
            </td>
        </tr>

        <%
                }
            } else {
        %>
        <tr>
            <td colspan="5" class="text-center text-muted">
                No Student Registrations Found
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