<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Student Dashboard - NEURA 2026</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:"Segoe UI", Arial, sans-serif;
}


body{
    background: url('<%=request.getContextPath()%>/image/Neura.png')
                no-repeat center center fixed;
    background-size: cover;
    min-height:100vh;
    display:flex;

}


/* Sidebar */
.sidebar{
    width:240px;
    height:100vh;
    position:fixed;
    background:#1e293b;
    padding-top:20px;
}

.sidebar h4{
    color:#38bdf8;
    text-align:center;
    margin-bottom:30px;
}

.sidebar a{
    display:block;
    padding:12px 20px;
    color:#cbd5e1;
    text-decoration:none;
    font-size:15px;
    transition:0.3s;
}

.sidebar a:hover{
    background:#334155;
    color:white;
}

/* Logout */
.logout{
    position:absolute;
    bottom:20px;
    width:100%;
}
.logout a{
    color:#f87171;
    font-weight:bold;
}

/* Main Content */
.content{
    margin-left:240px;
    padding:40px;
}

.card{
    border-radius:12px;
    transition:0.3s;
}

.card:hover{
    transform:translateY(-5px);
}
</style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h4>Student Panel</h4>

    <a href="<%=request.getContextPath()%>/student/dashboard">🏠 Dashboard</a>
    <a href="<%=request.getContextPath()%>/student/events">📅 All Events</a>
    <a href="<%=request.getContextPath()%>/student/my-events">✅ My Events</a>
    <a href="<%=request.getContextPath()%>/student/profile">👤 Profile</a>

    <div class="logout">
        <a href="<%=request.getContextPath()%>/logout">🚪 Logout</a>
    </div>
</div>

<!-- MAIN CONTENT -->
<div class="content">
    <h3 class="mb-4">Welcome, Student 👋</h3>

    <div class="row g-4">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-body text-center">
                    <h5 class="card-title">📅 All Events</h5>
                    <p class="card-text">Browse and register for events</p>
                    <a href="<%=request.getContextPath()%>/student/events" class="btn btn-primary">
                        View Events
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-body text-center">
                    <h5 class="card-title">✅ My Events</h5>
                    <p class="card-text">View your registered events</p>
                    <a href="<%=request.getContextPath()%>/student/my-events" class="btn btn-success">
                        My Events
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>