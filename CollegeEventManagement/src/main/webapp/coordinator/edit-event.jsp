<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.cems.entity.Event" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    Event event = (Event) request.getAttribute("event");

    String formattedDate = "";
    if(event != null && event.getEventDate() != null){
        try{
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            formattedDate = sdf.format(event.getEventDate());
        }catch(Exception e){
            formattedDate = event.getEventDate().toString();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Event</title>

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

<h3 class="mb-4">Edit Event</h3>

<div class="card p-4 card-box col-md-6">

<% if(event != null){ %>

<form action="edit-event" method="post">

    <input type="hidden" name="id" value="<%=event.getId()%>">

    <div class="mb-3">
        <label class="form-label">Title</label>
        <input type="text" name="title"
               value="<%=event.getTitle()%>"
               class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Description</label>
        <textarea name="description"
                  class="form-control"
                  rows="3"
                  required><%=event.getDescription()%></textarea>
    </div>

    <div class="mb-3">
        <label class="form-label">Date</label>
        <input type="date" name="date"
               value="<%=formattedDate%>"
               class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Location</label>
        <input type="text" name="location"
               value="<%=event.getLocation()%>"
               class="form-control" required>
    </div>

    <div class="d-flex justify-content-between">
        <a href="view-events" class="btn btn-secondary">Cancel</a>
        <button type="submit" class="btn btn-success">
            Update Event
        </button>
    </div>

</form>

<% } else { %>

<div class="alert alert-danger">
    Event not found.
</div>

<% } %>

</div>

</div>

</body>
</html>
    