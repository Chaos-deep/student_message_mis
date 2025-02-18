<%@ page language="java" import="java.sql.*" pageEncoding="utf-8"%>
<html>
<head>
<title>添加学生信息</title>
</head>
<body>
	<%
        request.setCharacterEncoding("utf-8");
        String sno = request.getParameter("sno");
        session.setAttribute("sno", sno);
        String sname = request.getParameter("sname");
        String ssex = request.getParameter("ssex");
        String ssdept = request.getParameter("ssdept");
        String sgrade = request.getParameter("sgrade");
        String driverName = "com.microsoft.sqlserver.jdbc.SQLServerDriver"; //加载JDBC驱动  
        String dbURL = "jdbc:sqlserver://localhost:1433; DatabaseName=student_message_mis";//连接服务器和数据库sample   
        String userName = "sa"; //默认用户名   
        String userPwd = "123456"; //密码      
        Class.forName(driverName);
        Connection dbConn = DriverManager.getConnection(dbURL, userName, userPwd);
        String sql="";
        sql="select * from student where sno="+sno;
        Statement stmt = dbConn.createStatement();
        ResultSet rs1 = stmt.executeQuery(sql);
        if(rs1.next()){
        	out.println("<script>alert('该学号已存在!请重新输入');location.href = 'add.jsp';</script>");
        }else{
        	String sql1 = "insert into student(sno,sname,ssex,ssdept,sgrade) values(?,?,?,?,?)";
        	String sql2 = "insert into home(sno,shome) values(?,?)";
        	PreparedStatement stmt1 = dbConn.prepareStatement(sql1);
            PreparedStatement stmt2 = dbConn.prepareStatement(sql2);
            stmt1.setString(1, sno);
            stmt1.setString(2, sname);
            stmt1.setString(3, ssex);
            stmt1.setString(4, ssdept);
            stmt1.setString(5, sgrade);
            stmt2.setString(1, sno);
            stmt2.setString(2,"无预警");
            
            int i = 0;
           	if (stmt1.executeUpdate()==1&&stmt2.executeUpdate()==1){
           		i=1;
           	}
            if (i == 1) {
                out.println("<script>alert('添加成功');location.href = 'index.jsp';</script>");

            } else {
                out.println("<script>alert('添加失败');location.href = 'add.jsp';</script>");
            }
            stmt2.close();
            stmt1.close();
        }
        
        stmt.close();

        dbConn.close();
    %>
</body>
</html>
