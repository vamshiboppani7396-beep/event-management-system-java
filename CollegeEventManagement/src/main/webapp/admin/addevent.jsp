<!DOCTYPE html>
<html>
<head>
<title>Add Event</title>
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

.box {
    width: 450px;
    margin: 60px auto;
    background:white;
    padding:25px;
    border-radius:10px;
}
input, textarea {
    width:100%;
    padding:10px;
    margin:8px 0;
}
button {
    background:#0d6efd;
    color:white;
    padding:12px;
    width:100%;
    border:none;
    border-radius:6px;
}
</style>
</head>
<body>

<div class="box">
<h2>Add Event</h2>

<form action="<%=request.getContextPath()%>/admin/addEvent" method="post">

    <input type="text" name="title" class="form-control" required>

    <textarea name="description" class="form-control" required></textarea>

    <input type="date" name="date" class="form-control" required>

    <input type="text" name="location" class="form-control" required>

    <button class="btn btn-success">Add Event</button>
</form>


</div>
</body>
</html>
