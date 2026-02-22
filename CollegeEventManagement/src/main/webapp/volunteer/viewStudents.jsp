<%@ page import="java.util.*, com.cems.entity.VolunteerEvent, com.cems.entity.Registration, com.cems.entity.User, com.cems.entity.Event" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Assigned Students</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        
   body{
    min-height:100vh;
    background:
        linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)),
        url('<%=request.getContextPath()%>/image/Neura.png')
        no-repeat center center fixed;
    background-size:cover;
    padding:40px;
}


        /* ========== SIDEBAR ========== */
        .sidebar {
            width: 240px;
            background: linear-gradient(180deg, #1f2933, #111827);
            color: white;
            position: fixed;
            height: 100vh;
            display: flex;
            flex-direction: column;
            box-shadow: 2px 0 12px rgba(0,0,0,0.18);
        }

        .sidebar h3 {
            text-align: center;
            padding: 24px 0;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            font-weight: 600;
        }

        .sidebar a {
            color: #cbd5e1;
            text-decoration: none;
            padding: 14px 24px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 15px;
            transition: all 0.3s ease;
            border-left: 3px solid transparent;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background-color: rgba(255,255,255,0.08);
            color: white;
            border-left: 3px solid #0d6efd;
        }

        .sidebar .logout {
            margin-top: auto;
            color: #fca5a5;
        }

        /* ========== MAIN CONTENT ========== */
        .main-content {
            margin-left: 240px;
            padding: 28px;
            width: 100%;
            animation: fadeIn 0.6s ease-in;
        }

        /* ========== CARDS & TABLES ========== */
        .event-card {
            border-radius: 14px;
            overflow: hidden;
            margin-bottom: 25px;
            transition: all 0.3s ease;
        }

        .event-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 28px rgba(0,0,0,0.12);
        }

        table th {
            white-space: nowrap;
        }

        /* ========== ANIMATION ========== */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(12px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<!-- ========== SIDEBAR ========== -->
<div class="sidebar">
    <h3>🤝 Volunteer</h3>

    <a href="<%=request.getContextPath()%>/volunteer/dashboard">
        🏠 Dashboard
    </a>

    <a href="<%=request.getContextPath()%>/volunteer/dashboard#availableEvents">
        📅 Available Events
    </a>

    <a href="<%=request.getContextPath()%>/assigned-students" class="active">
        🎓 My Students
    </a>

    <a href="#">
        👤 Profile
    </a>

    <a href="<%=request.getContextPath()%>/logout" class="logout">
        🚪 Logout
    </a>
</div>

<!-- ========== MAIN CONTENT ========== -->
<div class="main-content">

    <h2 class="text-center fw-bold mb-4">
        🎓 Students Assigned to Me
    </h2>

    <%
        List<VolunteerEvent> assignedEvents =
                (List<VolunteerEvent>) request.getAttribute("assignedEvents");

        if (assignedEvents == null || assignedEvents.isEmpty()) {
    %>
        <div class="alert alert-warning text-center">
            No students assigned yet.
        </div>
    <%
        } else {
            for (VolunteerEvent ve : assignedEvents) {
                Event event = ve.getEvent();
                List<Registration> regs = event.getRegistrations();
    %>

    <!-- EVENT CARD -->
    <div class="card event-card">
        <div class="card-header bg-primary text-white">
            <strong>
                <%= event.getTitle() %>
            </strong>
            <span class="float-end">
                Total Students: <%= regs != null ? regs.size() : 0 %>
            </span>
        </div>

        <div class="card-body p-0">
            <table class="table table-striped table-bordered mb-0">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Student Name</th>
                        <th>Email</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    if (regs != null && !regs.isEmpty()) {
                        for (Registration r : regs) {
                            User student = r.getUser();
                            String status =
                                (r.getStatus() != null) ? r.getStatus().name() : "PENDING";
                %>
                    <tr>
                        <td><%= student.getId() %></td>
                        <td><%= student.getName() %></td>
                        <td><%= student.getEmail() %></td>
                        <td>
                            <span class="badge bg-secondary">
                                <%= status %>
                            </span>
                        </td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="4" class="text-center text-muted">
                            No registrations for this event.
                        </td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>

    <%
            }
        }
    %>

</div>

</body>
</html>
