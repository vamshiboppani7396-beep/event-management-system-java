<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.cems.entity.Event" %>

<%
    Event event = (Event) request.getAttribute("event");
    if (event == null) {
%>
<!DOCTYPE html>
<html>
<head>
    <title>Error</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            min-height: 100vh;
            background:
                linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.45)),
                url('<%=request.getContextPath()%>/image/Neura.png')
                no-repeat center center fixed;
            background-size: cover;
        }

        .container {
            margin-top: 40px;
            background: rgba(255,255,255,0.95);
            padding: 25px;
            border-radius: 12px;
        }
    </style>
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="alert alert-danger text-center">
        <h4>Event not found!</h4>
        <a href="<%=request.getContextPath()%>/admin/view-events.jsp"
           class="btn btn-secondary mt-3">⬅ Back</a>
    </div>
</div>

</body>
</html>
<%
        return;
    }
%>

<html>
<head>
    <title>Edit Event</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">✏ Edit Event</h4>
        </div>

        <div class="card-body">
            <form action="<%=request.getContextPath()%>/admin/editEvent" method="post">

                <input type="hidden" name="id" value="<%= event.getId() %>">

                <div class="mb-3">
                    <label class="form-label">Event Title</label>
                    <input type="text" name="title" class="form-control"
                           value="<%= event.getTitle() %>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Description</label>
                    <textarea name="description" class="form-control" rows="3"
                              required><%= event.getDescription() %></textarea>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Date</label>
                        <input type="date" name="date" class="form-control"
                               value="<%= event.getEventDate() %>" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label class="form-label">Location</label>
                        <input type="text" name="location" class="form-control"
                               value="<%= event.getLocation() %>" required>
                    </div>
                </div>

                <div class="d-flex justify-content-end gap-2">
                    <a href="<%=request.getContextPath()%>/admin/view-events.jsp"
                       class="btn btn-outline-secondary">Cancel</a>
                    <button type="submit" class="btn btn-success">Update Event</button>
                </div>

            </form>
        </div>
    </div>
</div>

</body>
</html>
