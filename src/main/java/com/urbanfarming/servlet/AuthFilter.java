package com.urbanfarming.servlet;
import com.urbanfarming.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;
@WebFilter(urlPatterns={"/dashboard","/plots"})
public class AuthFilter implements Filter {
 @Override public void doFilter(ServletRequest request,ServletResponse response,FilterChain chain)throws IOException,ServletException{
  HttpServletRequest req=(HttpServletRequest)request; HttpServletResponse res=(HttpServletResponse)response;
  HttpSession session=req.getSession(false);
  User user=session==null?null:(User)session.getAttribute("user");
  if(user==null){res.sendRedirect(req.getContextPath()+"/index.jsp");return;}
  chain.doFilter(request,response);
 }
}