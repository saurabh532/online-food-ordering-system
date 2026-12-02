<%@ page import="java.sql.*"%>
<%
    String action=request.getParameter("action");
    if(action.equals("login")){
        String username=request.getParameter("username");
        String password=request.getParameter("password"); 
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/takeaway","root","Saurabh@9915");
            Statement stmt=con.createStatement();
            Statement stmt1=con.createStatement();
            ResultSet rs=stmt.executeQuery("select * from login where username='"+username+"'and password='"+password+"'");
            if(rs.next()){
                          response.sendRedirect("welcome.jsp?username="+username+"");
            }
            else
            {
                   response.sendRedirect("index.jsp");
            }
            con.close();
        }catch(Exception e){out.println(e);}
    }
%> 