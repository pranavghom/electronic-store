<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.store.model.CartItem" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Shopping Cart - Electronics Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

<%@ include file="navbar.jsp" %>

<div class="container my-5">
    <h3 class="fw-bold mb-4"><i class="bi bi-cart3 me-2"></i>Shopping Cart Summary</h3>

    <%
        List<CartItem> cartItems = (List<CartItem>) session.getAttribute("cartList");
        double grandTotal = 0.0;
        if (cartItems != null && !cartItems.isEmpty()) {
    %>
        <div class="row">
            <div class="col-lg-8 mb-4">
                <div class="card shadow-sm border-0">
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table class="table align-middle mb-0">
                                <thead class="table-light">
                                    <tr>
                                        <th scope="col" class="ps-4">Product</th>
                                        <th scope="col">Price</th>
                                        <th scope="col">Quantity</th>
                                        <th scope="col">Subtotal</th>
                                        <th scope="col" class="text-end pe-4">Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%
                                        for (CartItem item : cartItems) {
                                            grandTotal += item.getTotalPrice();
                                    %>
                                        <tr>
                                            <td class="ps-4">
                                                <div class="d-flex align-items-center">
                                                    <img src="<%= item.getProduct().getImageUrl() %>" alt="<%= item.getProduct().getName() %>" class="img-fluid rounded me-3" style="width: 50px; height: 50px; object-fit: contain;">
                                                    <div>
                                                        <h6 class="mb-0 fw-bold"><%= item.getProduct().getName() %></h6>
                                                        <small class="text-muted"><%= item.getProduct().getCategory() %></small>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>₹<%= String.format("%.2f", item.getProduct().getPrice()) %></td>
                                            <td style="width: 140px;">
                                                <form action="cart" method="get" class="d-flex align-items-center">
                                                    <input type="hidden" name="action" value="update">
                                                    <input type="hidden" name="id" value="<%= item.getProduct().getId() %>">
                                                    <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" class="form-control form-control-sm text-center me-2" onchange="this.form.submit()">
                                                </form>
                                            </td>
                                            <td class="fw-bold text-dark">₹<%= String.format("%.2f", item.getTotalPrice()) %></td>
                                            <td class="text-end pe-4">
                                                <a href="cart?action=remove&id=<%= item.getProduct().getId() %>" class="btn btn-sm btn-outline-danger">
                                                    <i class="bi bi-trash"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="card shadow-sm border-0">
                    <div class="card-body p-4">
                        <h5 class="fw-bold mb-3">Order Summary</h5>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Subtotal</span>
                            <span class="fw-semibold">₹<%= String.format("%.2f", grandTotal) %></span>
                        </div>
                        <div class="d-flex justify-content-between mb-3">
                            <span class="text-muted">Shipping Fee</span>
                            <span class="text-success fw-semibold">FREE</span>
                        </div>
                        <hr>
                        <div class="d-flex justify-content-between mb-4">
                            <span class="fs-5 fw-bold">Grand Total</span>
                            <span class="fs-5 fw-bold text-primary">₹<%= String.format("%.2f", grandTotal) %></span>
                        </div>
                        <div class="d-grid">
                            <a href="checkout.jsp" class="btn btn-warning fw-bold py-2">Proceed to Checkout</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    <% } else { %>
        <div class="text-center py-5 bg-white rounded shadow-sm border">
            <i class="bi bi-cart-x text-muted" style="font-size: 4rem;"></i>
            <h4 class="mt-3 text-muted">Your Shopping Cart is Empty</h4>
            <p class="text-muted">Explore items to add them to your cart.</p>
            <a href="index.jsp" class="btn btn-primary fw-bold mt-2">Continue Shopping</a>
        </div>
    <% } %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
