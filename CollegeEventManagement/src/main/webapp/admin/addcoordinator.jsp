<!DOCTYPE html>
<html>
<head>
    <title>Add Coordinator</title>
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
<body>

<div class="container mt-4" style="max-width: 500px;">
    <h3 class="mb-3">Add Coordinator</h3>

    <form action="<%=request.getContextPath()%>/admin/addCoordinator" method="post">

        <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text" name="name" class="form-control" required />
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" required />
        </div>

        <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" name="password" class="form-control" required />
        </div>

        <button class="btn btn-primary w-100">Add Coordinator</button>
    </form>
</div>

</body>
</html>
