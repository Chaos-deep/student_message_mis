<%@ page language="java" import="java.sql.*" pageEncoding="utf-8"%>
<html>
<head>
<title>修改完成</title>
<link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
	<%
    request.setCharacterEncoding("utf-8");
    String sno = request.getParameter("sno");
    String cno = request.getParameter("cno");
    String grade = request.getParameter("grade");
    String driverName = "com.microsoft.sqlserver.jdbc.SQLServerDriver"; //加载JDBC驱动  
    String dbURL = "jdbc:sqlserver://localhost:1433; DatabaseName=student_message_mis";//连接服务器和数据库sample   
    String userName = "sa"; //默认用户名   
    String userPwd = "123456"; //密码      
    Class.forName(driverName);
    Connection dbConn = DriverManager.getConnection(dbURL, userName, userPwd);
    
        String sql = "update sc set grade='" + grade + "' where sno=" + sno +"and cno=" + cno;
        PreparedStatement stmt1 = dbConn.prepareStatement(sql);
        
        int i = stmt1.executeUpdate();
    	
        if (i == 1) {
        	String s1 = "<script>alert('修改成功!');location.href = 'selectcourse.jsp?";
        	String s2 ="sno=" + sno;
        	out.println( s1 + s2 + "'</script>");
        } else {
        	String s1 = "<script>alert('修改失败!');location.href = 'addgrade.jsp?";
        	String s2 ="sno=" + sno;
        	out.println( s1 + s2 + "'</script>");
        }
        stmt1.close();
        dbConn.close();
    %>
</body>
</html>
