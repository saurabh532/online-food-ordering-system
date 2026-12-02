<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="WEB-INF/hotel-db.jspf" %>
<% if (!"POST".equals(request.getMethod())) { response.sendError(405); return; }
try(Connection con=hotelDb(); PreparedStatement s=con.prepareStatement("SELECT username FROM hotel_login WHERE username=? AND password=?")) {
s.setString(1,request.getParameter("username"));s.setString(2,request.getParameter("password"));try(ResultSet r=s.executeQuery()){if(r.next()){session.setAttribute("hotelUser",r.getString(1));response.sendRedirect("welcome_hotel.jsp");}else response.sendRedirect("hotel_login.jsp?error=1");}}
%>