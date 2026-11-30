package com.store.servlet;

import com.store.dao.UserDAO;
import com.store.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.loginUser(email, password);

        HttpSession session = request.getSession();

        if (user != null) {
            session.setAttribute("currentUser", user);
            session.setAttribute("succMsg", "Welcome back, " + user.getName() + "!");
            if ("ADMIN".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect("admin-orders.jsp");
            } else {
                response.sendRedirect("index.jsp");
            }
        } else {
            session.setAttribute("errorMsg", "Invalid Email or Password!");
            response.sendRedirect("login.jsp");
        }
    }
}
