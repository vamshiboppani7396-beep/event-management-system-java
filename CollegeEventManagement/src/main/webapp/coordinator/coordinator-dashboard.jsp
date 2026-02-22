<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Coordinator Dashboard</title>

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
    width:260px;
    height:100vh;
    position:fixed;
    background:rgba(255,255,255,0.15); /* 🔥 removed white */
    backdrop-filter:blur(12px);
    box-shadow:2px 0 25px rgba(0,0,0,0.4);
    padding-top:25px;
}

.sidebar h4{
    text-align:center;
    margin-bottom:30px;
    font-weight:700;
    color:#ffffff;
}

.sidebar a{
    display:block;
    padding:14px 22px;
    color:#e5e7eb;
    text-decoration:none;
    font-size:15px;
    transition:0.3s;
}

.sidebar a:hover{
    background:rgba(255,255,255,0.18);
    color:#38bdf8;
}

/* Logout */
.logout{
    position:absolute;
    bottom:20px;
    width:100%;
}

.logout a{
    color:#f87171;
    font-weight:600;
}

/* ===== MAIN CONTENT ===== */
.content{
    margin-left:260px;
    padding:50px;
    width:100%;
}

/* Glass panel */
.content-box{
    background:rgba(255,255,255,0.15); /* 🔥 removed white */
    backdrop-filter:blur(14px);
    border-radius:16px;
    padding:35px;
    box-shadow:0 15px 40px rgba(0,0,0,0.45);
}

.content h3{
    font-weight:700;
    margin-bottom:5px;
    color:#ffffff;
}

.content p{
    color:#e5e7eb;
}

/* ===== CARDS ===== */
.card-container{
    margin-top:30px;
    display:grid;
    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
    gap:25px;
}

.card{
    background:rgba(255,255,255,0.18); /* 🔥 glass cards */
    backdrop-filter:blur(10px);
    border-radius:16px;
    padding:25px;
    box-shadow:0 10px 25px rgba(0,0,0,0.4);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-8px);
    background:rgba(255,255,255,0.25);
}

.card h5{
    font-weight:700;
    color:#ffffff;
}

.card p{
    color:#e5e7eb;
}

.card a{
    text-decoration:none;
    font-weight:600;
    color:#38bdf8;
}
</style>

</head>
<body>

<!-- ===== SIDEBAR ===== -->
<div class="sidebar">
    <h4>Coordinator Panel</h4>

    <a href="<%= request.getContextPath() %>/coordinator/add-event">➕ Add Event</a>
    <a href="<%= request.getContextPath() %>/coordinator/view-events">📅 View Events</a>
    <a href="<%= request.getContextPath() %>/coordinator/view-student-registrations">🎓 Student Registrations</a>
    <a href="<%= request.getContextPath() %>/coordinator/view-volunteers">🙋 View Volunteers</a>
    <a href="<%= request.getContextPath() %>/coordinator/view-volunteer-requests">⏳ Volunteer Requests</a>
    <a href="<%= request.getContextPath() %>/coordinator/view-volunteer-assignments">✅ Volunteer Assignments</a>

    <div class="logout">
        <a href="<%= request.getContextPath() %>/logout">🚪 Logout</a>
    </div>
</div>

<!-- ===== MAIN CONTENT ===== -->
<div class="content">
    <div class="content-box">
        <h3>Welcome, Coordinator 👋</h3>
        <p>Manage events, student registrations, and volunteers efficiently.</p>

        <div class="card-container">

            <div class="card">
                <h5>📅 Events</h5>
                <p>Create and manage events</p>
                <a href="<%= request.getContextPath() %>/coordinator/view-events">Go →</a>
            </div>

            <div class="card">
                <h5>🎓 Students</h5>
                <p>View student registrations</p>
                <a href="<%= request.getContextPath() %>/coordinator/view-student-registrations">Go →</a>
            </div>

            <div class="card">
                <h5>🙋 Volunteers</h5>
                <p>Approve and assign volunteers</p>
                <a href="<%= request.getContextPath() %>/coordinator/view-volunteer-requests">Go →</a>
            </div>

        </div>
    </div>
</div>

</body>
</html>