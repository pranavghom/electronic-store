
<%@ page import="com.store.model.User" %>
<%@ page import="com.store.model.CartItem" %>
<%@ page import="java.util.List" %>
<%
    User loggedInUser = (User) session.getAttribute("currentUser");
    List<CartItem> cartList = (List<CartItem>) session.getAttribute("cartList");
    int cartCount = 0;
    if (cartList != null) {
        for (CartItem item : cartList) {
            cartCount += item.getQuantity();
        }
    }
%>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold text-warning" href="index.jsp">
            <i class="bi bi-cpu-fill me-2"></i>ElectroStore
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link active" href="index.jsp">Catalog</a>
                </li>
            </ul>
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item me-3">
                    <a class="btn btn-outline-warning position-relative" href="cart.jsp">
                        <i class="bi bi-cart3"></i> Cart
                        <% if (cartCount > 0) { %>
                            <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                                <%= cartCount %>
                            </span>
                        <% } %>
                    </a>
                </li>
                <% if (loggedInUser == null) { %>
                    <li class="nav-item me-2">
                        <a class="btn btn-sm btn-outline-light" href="login.jsp">Login</a>
                    </li>
                    <li class="nav-item">
                        <a class="btn btn-sm btn-warning" href="register.jsp">Register</a>
                    </li>
                <% } else { %>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle text-light" href="#" id="userDropdown" role="button" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle me-1"></i> <%= loggedInUser.getName() %>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end shadow">
                            <li><a class="dropdown-item" href="orders.jsp"><i class="bi bi-box-seam me-2"></i>My Orders</a></li>
                            <% if ("ADMIN".equalsIgnoreCase(loggedInUser.getRole())) { %>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item text-primary" href="admin-orders.jsp"><i class="bi bi-speedometer2 me-2"></i>Admin Orders Console</a></li>
                            <% } %>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item text-danger" href="LogoutServlet"><i class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
                        </ul>
                    </li>
                <% } %>
            </ul>
        </div>
    </div>
</nav>
