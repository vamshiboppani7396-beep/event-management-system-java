<%@ page import="java.util.List" %>
<%@ page import="com.cems.entity.User" %>
<!DOCTYPE html>
<html>
<head>
<title>Students</title>
<style>
body{
    background: url('<%=request.getContextPath()%>/image/Neura.png')
                no-repeat center center fixed;
    background-size: cover;
    min-height:100vh;
    display:flex;
}

table {
    width:70%;
    margin:40px auto;
    background:white;
    border-collapse:collapse;
}
th, td { padding:12px; border-bottom:1px solid #ddd; }
th { background:#6f42c1; color:white; }
</style>
</head>
<body>

<h2 style="text-align:center;">Students</h2>

<table>
<tr>
<th>Name</th>
<th>Email</th>
</tr>

<%
List<User> list = (List<User>)request.getAttribute("students");
for(User u : list){
%>
<tr>
<td><%=u.getName()%></td>
<td><%=u.getEmail()%></td>
</tr>
<% } %>

</table>
</body>
</html>
