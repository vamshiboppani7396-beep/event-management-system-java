<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.cems.entity.Event" %>
<%@ page import="java.text.SimpleDateFormat" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Events</title>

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

<div class="d-flex justify-content-between align-items-center mb-4">
    <h3>Manage Events</h3>
    <a href="add-event" class="btn btn-primary">+ Add Event</a>
</div>

<div class="card p-4 card-box">

<table class="table table-hover align-middle">
<thead class="table-dark">
<tr>
<th>ID</th>
<th>Title</th>
<th>Date</th>
<th>Action</th>
</tr>
</thead>

<tbody>

<%
List<Event> events = (List<Event>)request.getAttribute("events");

if(events != null && !events.isEmpty()){

SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy");

for(Event e : events){
%>

<tr>
<td><%=e.getId()%></td>
<td><%=e.getTitle()%></td>
<td>
<%
try{
    out.print(sdf.format(e.getEventDate()));
}catch(Exception ex){
    out.print(e.getEventDate());
}
%>
</td>
<td>
<a href="edit-event?id=<%=e.getId()%>"
   class="btn btn-warning btn-sm">Edit</a>

<a href="delete-event?id=<%=e.getId()%>"
   class="btn btn-danger btn-sm"
   onclick="return confirm('Are you sure you want to delete this event?');">
   Delete
</a>
</td>
</tr>

<%
}
}else{
%>

<tr>
<td colspan="4" class="text-center text-muted">
No Events Found
</td>
</tr>

<%
}
%>

</tbody>
</table>

</div>

</div>

</body>
</html>
