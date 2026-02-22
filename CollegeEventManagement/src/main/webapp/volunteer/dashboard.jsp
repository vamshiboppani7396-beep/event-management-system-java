<%@ page import="java.util.*, com.cems.entity.Event, com.cems.entity.VolunteerEvent" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Volunteer Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:"Segoe UI", Arial, sans-serif;
}

/* ===== BACKGROUND ===== */
body{
    min-height:100vh;
    background:
        linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.45)),
        url('<%=request.getContextPath()%>/image/Neura.png')
        no-repeat center center fixed;
    background-size:cover;
    display:flex;
}

/* ===== SIDEBAR (GLASS) ===== */
.sidebar{
    width:240px;
    height:100vh;
    position:fixed;
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(12px);
    box-shadow:2px 0 25px rgba(0,0,0,0.4);
    color:#fff;
    display:flex;
    flex-direction:column;
}

.sidebar h3{
    text-align:center;
    padding:24px 0;
    font-weight:700;
    border-bottom:1px solid rgba(255,255,255,0.2);
}

.sidebar a{
    color:#e5e7eb;
    text-decoration:none;
    padding:14px 24px;
    display:flex;
    align-items:center;
    gap:10px;
    font-size:15px;
    transition:0.3s;
    border-left:3px solid transparent;
}

.sidebar a:hover,
.sidebar a.active{
    background:rgba(255,255,255,0.18);
    color:#38bdf8;
    border-left:3px solid #38bdf8;
}

.sidebar .logout{
    margin-top:auto;
    color:#f87171;
}

/* ===== MAIN CONTENT ===== */
.main-content{
    margin-left:240px;
    padding:35px;
    width:100%;
    animation:fadeIn 0.6s ease-in;
}

.main-content h2{
    color:#ffffff;
}

.main-content h4{
    color:#e5e7eb;
}

/* ===== EVENT CARDS (GLASS) ===== */
.event-card{
    border-radius:16px;
    overflow:hidden;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(12px);
    box-shadow:0 12px 30px rgba(0,0,0,0.4);
    transition:0.3s;
}

.event-card:hover{
    transform:translateY(-6px);
    background:rgba(255,255,255,0.22);
}

.card-header{
    background:rgba(0,0,0,0.35) !important;
    color:#ffffff !important;
    font-weight:600;
}

.card-body{
    color:#e5e7eb;
}

.card-body p{
    color:#e5e7eb;
}

/* ===== BUTTONS ===== */
.btn-success{
    background:#22c55e;
    border:none;
}

.btn-info{
    background:#38bdf8;
    border:none;
}

/* ===== ALERTS ===== */
.alert{
    background:rgba(255,255,255,0.15);
    color:#ffffff;
    border:none;
}

/* ===== ANIMATION ===== */
@keyframes fadeIn{
    from{opacity:0; transform:translateY(15px);}
    to{opacity:1; transform:translateY(0);}
}
</style>
</head>

<body>

<!-- ===== SIDEBAR ===== -->
<div class="sidebar">
    <h3>🤝 Volunteer</h3>

    <a href="#availableEvents" class="active">📅 Available Events</a>
    <a href="#approvedEvents">✅ My Approved Events</a>
    <a href="#">👤 Profile</a>

    <a href="<%=request.getContextPath()%>/logout" class="logout">🚪 Logout</a>
</div>

<!-- ===== MAIN CONTENT ===== -->
<div class="main-content">

    <h2 class="text-center fw-bold mb-4">
        👋 Welcome, <span class="text-info">Volunteer</span>
    </h2>

    <!-- ===== AVAILABLE EVENTS ===== -->
    <h4 id="availableEvents" class="fw-semibold mb-3">📌 Available Events</h4>

    <%
        List<Event> availableEvents = (List<Event>) request.getAttribute("availableEvents");
        if (availableEvents == null || availableEvents.isEmpty()) {
    %>
        <div class="alert alert-warning">No events available to register.</div>
    <%
        } else {
            for (Event e : availableEvents) {
    %>
        <div class="card mb-4 event-card">
            <div class="card-header">
                <%= e.getTitle() %> | <%= e.getEventDate() %> | <%= e.getLocation() %>
            </div>
            <div class="card-body">
                <p><%= e.getDescription() %></p>
                <a href="<%=request.getContextPath()%>/register-event?id=<%= e.getId() %>"
                   class="btn btn-success">
                    Register
                </a>
            </div>
        </div>
    <%
            }
        }
    %>

    <hr class="my-4 border-light">

    <!-- ===== APPROVED EVENTS ===== -->
    <h4 id="approvedEvents" class="fw-semibold mb-3">✅ My Approved Events</h4>

    <%
        List<VolunteerEvent> assignedEvents =
                (List<VolunteerEvent>) request.getAttribute("assignedEvents");

        if (assignedEvents == null || assignedEvents.isEmpty()) {
    %>
        <div class="alert alert-warning">No approved events yet.</div>
    <%
        } else {
            for (VolunteerEvent ve : assignedEvents) {
                Event e = ve.getEvent();
    %>
        <div class="card mb-4 event-card">
            <div class="card-header">
                <%= e.getTitle() %> | <%= e.getEventDate() %> | <%= e.getLocation() %>
            </div>
            <div class="card-body">
                <p><%= e.getDescription() %></p>
                <a href="<%=request.getContextPath()%>/volunteer/viewStudents?eventId=<%= e.getId() %>"
                   class="btn btn-info">
                    View Registered Students
                </a>
            </div>
        </div>
    <%
            }
        }
    %>

</div>

</body>
</html>