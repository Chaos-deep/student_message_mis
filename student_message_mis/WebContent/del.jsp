<%@ page contentType="text/html; charset=utf-8" language="java"
	import="java.sql.*" pageEncoding="utf-8"%>
<html>
<head>
<title>删除学生信息</title>
<link rel="stylesheet"
	href="https://cdn.staticfile.org/twitter-bootstrap/4.3.1/css/bootstrap.min.css">
</head>
<body>
	<%
        request.setCharacterEncoding("utf-8");
        String sno = request.getParameter("sno");
        String driverName = "com.microsoft.sqlserver.jdbc.SQLServerDriver"; //加载JDBC驱动  
        String dbURL = "jdbc:sqlserver://localhost:1433; DatabaseName=student_message_mis";//连接服务器和数据库sample   
        String userName = "sa"; //默认用户名   
        String userPwd = "123456"; //密码
        Class.forName(driverName);
        Connection dbConn = DriverManager.getConnection(dbURL, userName, userPwd);
        
        String sql = "delete from home where sno="+sno;
        PreparedStatement stmt1 = dbConn.prepareStatement(sql);
        int i1 = stmt1.executeUpdate();
        
        sql = "delete from sc where sno="+sno;
        PreparedStatement stmt2 = dbConn.prepareStatement(sql);
       	int i2 = stmt2.executeUpdate();
       	
       	sql = "delete from student where sno="+sno;
       	PreparedStatement stmt3 = dbConn.prepareStatement(sql);
       	int i3 = stmt3.executeUpdate();
       	
        int i = 0;
        if(i1==1&&i2==1&&i3==1){
        	i = 1;
        }
        if (i == 1) {
            out.println("<script>alert('删除成功');location.href = 'index.jsp';</script>");
        } else {
            out.println("<script>alert('删除成功');location.href = 'index.jsp';</script>");
        }
        
        stmt1.close();
        stmt2.close();
        stmt3.close();
       
        dbConn.close();
    %>
</body>
</html>
