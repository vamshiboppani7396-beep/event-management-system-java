<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard - NEURA 2026</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:"Segoe UI", Arial, sans-serif;
}

/* Background */
body{
    background: url('<%=request.getContextPath()%>/image/Neura.png')
                no-repeat center center fixed;
    background-size: cover;
    min-height:100vh;
    display:flex;
}


/* Sidebar */
.sidebar{
    width:260px;
    height:100vh;
    position:fixed;
    left:0;
    top:0;
    background: rgba(15,23,42,0.95);
    backdrop-filter: blur(10px);
    border-right:1px solid rgba(255,255,255,0.1);
    padding:25px 0;
}

.sidebar h2{
    color:#38bdf8;
    text-align:center;
    margin-bottom:30px;
    letter-spacing:1px;
}

.sidebar a{
    display:block;
    padding:14px 25px;
    color:#cbd5e1;
    text-decoration:none;
    font-size:15px;
    transition:0.3s;
}

.sidebar a:hover{
    background:rgba(56,189,248,0.15);
    color:#ffffff;
}

/* Logout */
.logout{
    position:absolute;
    bottom:20px;
    width:100%;
}
.logout a{
    color:#f87171;
}

/* Main Content */
.main{
    margin-left:260px;
    padding:40px;
    width:100%;
    color:white;
}

/* Header */
.main h1{
    margin-bottom:10px;
    font-size:28px;
}
.main p{
    margin-bottom:30px;
    color:#cbd5e1;
}

/* Cards */
.card-container{
    display:grid;
    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
    gap:25px;
}

.card{
    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(12px);
    border:1px solid rgba(255,255,255,0.15);
    padding:25px;
    border-radius:15px;
    box-shadow:0 8px 30px rgba(0,0,0,0.4);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-8px);
    box-shadow:0 0 25px rgba(56,189,248,0.4);
}

.card h3{
    margin-bottom:10px;
    color:#38bdf8;
}

.card p{
    font-size:14px;
    color:#e5e7eb;
    margin-bottom:15px;
}

.card a{
    text-decoration:none;
    font-weight:bold;
    color:#0ea5e9;
}

/* Responsive */
@media(max-width:768px){
    .sidebar{
        width:220px;
    }
    .main{
        margin-left:220px;
        padding:25px;
    }
}
</style>
</head>

<body>

<!-- Sidebar -->
<div class="sidebar">
    <h2>NEURA 2026</h2>

    <a href="<%=request.getContextPath()%>/admin/addEvent">➕ Add Event</a>
    <a href="<%=request.getContextPath()%>/admin/viewEvents">📋 View Events</a>
    <a href="<%=request.getContextPath()%>/admin/addCoordinator">➕ Add Coordinator</a>
    <a href="<%=request.getContextPath()%>/admin/viewCoordinators">👥 Coordinators</a>
    <a href="<%=request.getContextPath()%>/admin/viewStudents">🎓 Students</a>
    <a href="<%=request.getContextPath()%>/admin/viewVolunteers">🙋 Volunteers</a>

    <div class="logout">
        <a href="<%=request.getContextPath()%>/logout">🚪 Logout</a>
    </div>
</div>

<!-- Main -->
<div class="main">
    <h1>Welcome, Admin 👋</h1>
    <p>Manage NEURA 2026 events, users, and activities from here.</p>

    <div class="card-container">

        <div class="card">
            <h3>Manage Events</h3>
            <p>Create, update and delete technical events</p>
            <a href="<%=request.getContextPath()%>/admin/viewEvents">Go →</a>
        </div>

        <div class="card">
            <h3>Coordinators</h3>
            <p>Add and manage event coordinators</p>
            <a href="<%=request.getContextPath()%>/admin/viewCoordinators">Go →</a>
        </div>

        <div class="card">
            <h3>Students</h3>
            <p>View registered student participants</p>
            <a href="<%=request.getContextPath()%>/admin/viewStudents">Go →</a>
        </div>

        <div class="card">
            <h3>Volunteers</h3>
            <p>Approve and manage volunteers</p>
            <a href="<%=request.getContextPath()%>/admin/viewVolunteers">Go →</a>
        </div>

    </div>
</div>

</body>
</html>