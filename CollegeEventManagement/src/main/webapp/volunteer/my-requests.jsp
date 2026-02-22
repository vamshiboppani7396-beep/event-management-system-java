<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.cems.entity.VolunteerEvent" %>

<!DOCTYPE html>
<html>
<head>
<title>My Volunteer Requests</title>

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
        linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)),
        url('<%=request.getContextPath()%>/image/Neura.png')
        no-repeat center center fixed;
    background-size:cover;
    padding:40px;
}


/* ===== GLASS CONTAINER ===== */
.glass-box{
    max-width:800px;
    margin:auto;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(14px);
    border-radius:16px;
    padding:30px;
    box-shadow:0 15px 35px rgba(0,0,0,0.4);
    color:#ffffff;
}

.glass-box h3{
    text-align:center;
    font-weight:700;
    margin-bottom:25px;
}

/* ===== TABLE ===== */
.table{
    color:#ffffff;
}

.table thead{
    background:rgba(0,0,0,0.5);
}

.table tbody tr{
    background:rgba(255,255,255,0.08);
}

.table tbody tr:hover{
    background:rgba(255,255,255,0.18);
}

.table th,
.table td{
    border-color:rgba(255,255,255,0.2);
}

/* ===== NO DATA ===== */
.no-data{
    text-align:center;
    color:#e5e7eb;
    font-style:italic;
}
</style>
</head>

<body>

<div class="glass-box">
    <h3>📌 My Volunteer Requests</h3>

    <table class="table table-hover">
        <thead>
            <tr>
                <th>Event</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>

        <%
            List<VolunteerEvent> list =
            (List<VolunteerEvent>) request.getAttribute("requests");

            if(list != null && !list.isEmpty()){
                for(VolunteerEvent ve : list){
        %>
            <tr>
                <td><%= ve.getEvent().getTitle() %></td>
                <td>
                    <span class="badge 
                    <%= ve.getStatus().name().equals("PENDING") ? "bg-warning text-dark" :
                         ve.getStatus().name().equals("APPROVED") ? "bg-success" : "bg-danger" %>">
                        <%= ve.getStatus() %>
                    </span>
                </td>
            </tr>
        <%
                }
            } else {
        %>
            <tr>
                <td colspan="2" class="no-data">No Requests Found</td>
            </tr>
        <%
            }
        %>

        </tbody>
    </table>
</div>

</body>
</html>