<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Event</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    min-height:100vh;
    background:
        linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.45)),
        url('<%=request.getContextPath()%>/image/Neura.png')
        no-repeat center center fixed;
    background-size:cover;
    display:flex;
}


.sidebar {
    height: 100vh;
    background: #1e293b;
    color: white;
    position: fixed;
    width: 240px;
}

.sidebar h4 {
    padding: 20px;
    text-align: center;
    border-bottom: 1px solid #334155;
}

.sidebar a {
    display: block;
    padding: 15px 20px;
    color: #cbd5e1;
    text-decoration: none;
    transition: 0.3s;
}

.sidebar a:hover {
    background: #334155;
    color: white;
}

.content {
    margin-left: 240px;
    padding: 40px;
}

.card-box {
    border-radius: 15px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.08);
}
</style>
</head>

<body>

<!-- Sidebar -->
<div class="sidebar">
    <h4>Coordinator</h4>
    <a href="coordinator-dashboard.jsp">Dashboard</a>
    <a href="view-events" class="bg-dark text-white">Manage Events</a>
    <a href="view-registrations">Registrations</a>
    <a href="view-volunteer-assignments">Assignments</a>
    <a href="logout">Logout</a>
</div>

<!-- Content -->
<div class="content">

<h3 class="mb-4">Add New Event</h3>

<div class="card p-4 card-box col-md-6">

<form method="post" action="add-event">

    <div class="mb-3">
        <label class="form-label">Title</label>
        <input type="text" name="title" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Description</label>
        <textarea name="description" class="form-control" rows="3" required></textarea>
    </div>

    <div class="mb-3">
        <label class="form-label">Location</label>
        <input type="text" name="location" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Date</label>
        <input type="date" name="date" class="form-control" required>
    </div>

    <div class="d-flex justify-content-between">
        <a href="view-events" class="btn btn-secondary">Cancel</a>
        <button type="submit" class="btn btn-primary">Save Event</button>
    </div>

</form>

</div>

</div>

</body>
</html>
