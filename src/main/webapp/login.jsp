<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Account Login - Electronics Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

<%@ include file="navbar.jsp" %>

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow border-0">
                <div class="card-header bg-dark text-white text-center py-3">
                    <h4 class="fw-bold mb-0">Account Login</h4>
                </div>
                <div class="card-body p-4">
                    <%
                        String succMsg = (String) session.getAttribute("succMsg");
                        String errorMsg = (String) session.getAttribute("errorMsg");
                        if (succMsg != null) {
                    %>
                        <div class="alert alert-success" role="alert"><%= succMsg %></div>
                    <%
                            session.removeAttribute("succMsg");
                        }
                        if (errorMsg != null) {
                    %>
                        <div class="alert alert-danger" role="alert"><%= errorMsg %></div>
                    <%
                            session.removeAttribute("errorMsg");
                        }
                    %>

                    <form action="LoginServlet" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Email Address</label>
                            <input type="email" name="email" class="form-control" placeholder="name@example.com" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Password</label>
                            <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                        </div>
                        <div class="d-grid mt-4">
                            <button type="submit" class="btn btn-dark fw-bold">Sign In</button>
                        </div>
                    </form>
                </div>
                <div class="card-footer text-center py-3 bg-white">
                    <small class="text-muted">Need an account? <a href="register.jsp" class="text-dark fw-bold">Register Here</a></small>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
