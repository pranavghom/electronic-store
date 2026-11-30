<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.store.dao.ProductDAO" %>
<%@ page import="com.store.model.Product" %>
<%@ page import="java.util.List" %>
<%
    ProductDAO dao = new ProductDAO();
    List<Product> products = dao.getAllProducts();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Electronics Store - Catalog</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

<%@ include file="navbar.jsp" %>

<div class="container my-5">
    <%
        String msg = (String) session.getAttribute("succMsg");
        String errMsg = (String) session.getAttribute("errorMsg");
        if (msg != null) {
    %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <%= msg %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <%
            session.removeAttribute("succMsg");
        }
        if (errMsg != null) {
    %>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <%= errMsg %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <%
            session.removeAttribute("errorMsg");
        }
    %>

    <div class="p-4 mb-4 bg-white rounded-3 shadow-sm border">
        <div class="container-fluid py-2">
            <h1 class="display-6 fw-bold text-dark">Latest Electronics Hardware</h1>
            <p class="col-md-8 fs-6 text-muted">Explore our latest component arrivals, high-performance laptops, and flagship mobile technology.</p>
        </div>
    </div>

    <div class="row row-cols-1 row-cols-md-3 g-4">
        <%
            if (products != null && !products.isEmpty()) {
                for (Product p : products) {
        %>
            <div class="col">
                <div class="card h-100 shadow-sm border-0">
                    <img src="<%= p.getImageUrl() %>" class="card-img-top p-3 rounded" style="height: 220px; object-fit: contain;" alt="<%= p.getName() %>">
                    <div class="card-body d-flex flex-column">
                        <div class="mb-2">
                            <span class="badge bg-secondary"><%= p.getCategory() %></span>
                        </div>
                        <h5 class="card-title text-dark fw-bold"><%= p.getName() %></h5>
                        <p class="card-text text-muted small flex-grow-1"><%= p.getDescription() %></p>
                        <div class="d-flex justify-content-between align-items-center mt-3">
                            <span class="fs-5 fw-bold text-primary">₹<%= String.format("%.2f", p.getPrice()) %></span>
                            <a href="cart?action=add&id=<%= p.getId() %>" class="btn btn-warning btn-sm fw-bold">
                                <i class="bi bi-cart-plus me-1"></i> Add to Cart
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        <%
                }
            } else {
        %>
            <div class="col-12 text-center py-5">
                <h4 class="text-muted">No products available in database.</h4>
            </div>
        <%
            }
        %>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
