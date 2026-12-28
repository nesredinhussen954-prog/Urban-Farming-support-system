package com.urbanfarming.servlet;
import com.urbanfarming.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
 @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
  User user=(User)req.getSession().getAttribute("user");
  req.setAttribute("user",user);
  req.getRequestDispatcher("/dashboard.jsp").forward(req,resp);
 }
}