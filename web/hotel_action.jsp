<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="WEB-INF/hotel-db.jspf" %>
<% if(session.getAttribute("hotelUser")==null){response.sendRedirect("hotel_login.jsp");return;} %>
<% if(!"POST".equals(request.getMethod())){response.sendError(405);return;} int id=Integer.parseInt(request.getParameter("id"));String action=request.getParameter("action");
try(Connection con=hotelDb()){
String sql; int value=0;
if("prepare".equals(action)){value=Integer.parseInt(request.getParameter("minutes"));if(value<1||value>180){response.sendError(400);return;}sql="UPDATE order_workflow SET status='PREPARING',prep_deadline=TIMESTAMPADD(MINUTE,?,CURRENT_TIMESTAMP) WHERE order_id=? AND status='PENDING'";}
else if("ready".equals(action)){sql="UPDATE order_workflow SET status='READY' WHERE order_id=? AND status='PREPARING'";}
else if("assign".equals(action)){value=Integer.parseInt(request.getParameter("delivery"));sql="UPDATE order_workflow SET status='ASSIGNED',delivery_id=? WHERE order_id=? AND status='READY' AND EXISTS (SELECT 1 FROM delivery WHERE db_id=?)";}
else{response.sendError(400);return;}
try(PreparedStatement s=con.prepareStatement(sql)){if("ready".equals(action))s.setInt(1,id);else{s.setInt(1,value);s.setInt(2,id);if("assign".equals(action))s.setInt(3,value);}if(s.executeUpdate()!=1){response.sendError(409,"Order status or delivery selection changed. Refresh dashboard.");return;}}}
response.sendRedirect("welcome_hotel.jsp"); %>