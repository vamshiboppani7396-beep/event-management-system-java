<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.cems.entity.VolunteerEvent" %>

<!DOCTYPE html>
<html>
<head>
<title>Volunteer Approvals</title>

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

.card{
    border-radius:15px;
    box-shadow:0 8px 20px rgba(0,0,0,0.1);
}
.table th{
    background-color:#0d6efd;
    color:white;
}
.search-box{
    max-width:300px;
}
</style>
</head>

<body>

<div class="container mt-5">
<div class="card p-4">

<div class="d-flex justify-content-between align-items-center mb-3">
    <h4 class="fw-bold text-primary">Volunteer Approvals</h4>
    <input type="text" class="form-control search-box"
           placeholder="Search..."
           onkeyup="filterTable(this)">
</div>

<table class="table table-hover table-bordered text-center" id="volunteerTable">
<thead>
<tr>
    <th>ID</th>
    <th>Volunteer</th>
    <th>Event</th>
    <th>Status</th>
    <th>Action</th>
</tr>
</thead>

<tbody>
<%
List<VolunteerEvent> list =
    (List<VolunteerEvent>) request.getAttribute("volunteerEvents");

if (list != null && !list.isEmpty()) {
    for (VolunteerEvent ve : list) {
        String status = ve.getStatus().name();
        String badge =
            "PENDING".equals(status) ? "bg-warning" :
            "APPROVED".equals(status) ? "bg-success" : "bg-danger";
%>
<tr>
    <td><%= ve.getId() %></td>
    <td><%= ve.getVolunteer().getName() %></td>
    <td><%= ve.getEvent().getTitle() %></td>

    <td>
        <span class="badge <%= badge %>">
            <%= status %>
        </span>
    </td>

    <td>
    <% if ("PENDING".equals(status)) { %>
        <form action="<%=request.getContextPath()%>/coordinator/approve-volunteer"
      method="post">
    <input type="hidden" name="id" value="${volunteer.id}">
    <input type="hidden" name="action" value="APPROVE">
    <button class="btn btn-success btn-sm">Approve</button>
</form>

<form action="<%=request.getContextPath()%>/coordinator/approve-volunteer"
      method="post">
    <input type="hidden" name="id" value="${volunteer.id}">
    <input type="hidden" name="action" value="REJECT">
    <button class="btn btn-danger btn-sm">Reject</button>
</form>
    <% } %>
    </td>
</tr>
<%
    }
} else {
%>
<tr>
    <td colspan="5" class="text-muted">No Volunteer Registrations</td>
</tr>
<%
}
%>
</tbody>
</table>

</div>
</div>

<script>
function filterTable(input){
    let filter = input.value.toLowerCase();
    let rows = document.querySelectorAll("#volunteerTable tbody tr");
    rows.forEach(row => {
        row.style.display =
            row.innerText.toLowerCase().includes(filter) ? "" : "none";
    });
}
</script>

</body>
</html>