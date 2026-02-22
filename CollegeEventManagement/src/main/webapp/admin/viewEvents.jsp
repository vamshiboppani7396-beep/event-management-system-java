<%@ page import="java.util.List" %>
<%@ page import="com.cems.entity.Event" %>
<!DOCTYPE html>
<html>
<head>
<title>Events</title>
<style>
body{
    background: url('<%=request.getContextPath()%>/image/Neura.png')
                no-repeat center center fixed;
    background-size: cover;
    min-height:100vh;
    display:flex;
}

table {
    width:90%;
    margin:40px auto;
    border-collapse:collapse;
    background:white;
}
th, td {
    padding:12px;
    border-bottom:1px solid #ddd;
}
th { background:#0d6efd; color:white; }
a { text-decoration:none; margin-right:10px; }
</style>
</head>
<body>

<h2 style="text-align:center;">Events</h2>

<table>
<tr>
    <th>Title</th>
    <th>Date</th>
    <th>Location</th>
    <th>Action</th>
</tr>

<%
List<Event> events = (List<Event>) request.getAttribute("events");
if (events != null) {
    for (Event e : events) {
%>
<tr>
    <td><%= e.getTitle() %></td>
    <td><%= e.getEventDate() %></td>
    <td><%= e.getLocation() %></td>
    <td>
        <a href="<%= request.getContextPath() %>/admin/editEvent?id=<%= e.getId() %>">Edit</a>
        <a href="<%= request.getContextPath() %>/admin/deleteEvent?id=<%= e.getId() %>"
           onclick="return confirm('Are you sure?')">Delete</a>
    </td>
</tr>
<%
    }
}
%>

</table>
</body>
</html>
