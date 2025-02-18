<%@ page language="java" import="java.sql.*" pageEncoding="utf-8"%>
<html>
<head>
<title>添加学生成绩</title>
</head>
<body>
	<%
        request.setCharacterEncoding("utf-8");
		String sno = request.getParameter("sno");
		session.setAttribute("sno", sno);
        String cno = request.getParameter("cno");
        session.setAttribute("cno", cno);
        String grade = request.getParameter("grade");
        String driverName = "com.microsoft.sqlserver.jdbc.SQLServerDriver"; //加载JDBC驱动  
        String dbURL = "jdbc:sqlserver://localhost:1433; DatabaseName=student_message_mis";//连接服务器和数据库sample   
        String userName = "sa"; //默认用户名   
        String userPwd = "123456"; //密码      
        Class.forName(driverName);
        Connection dbConn = DriverManager.getConnection(dbURL, userName, userPwd);
        
        String sql="";
        sql = "select sno,cno,grade from sc where cno= " + cno + " and sno=" + sno;

        Statement stmt1 = dbConn.createStatement();
        ResultSet rs1 = stmt1.executeQuery(sql);
        out.println(rs1);
        if(rs1.next()){
        	String s1 = "<script>alert('该课程号已存在!请重新输入');location.href = 'selectcourse.jsp?";
        	String s2 ="sno=" + sno;
        	out.println( s1 + s2 + "'</script>");
        }else{
        	sql = "insert into sc(sno,cno,grade) values(?,?,?)";
            PreparedStatement stmt = dbConn.prepareStatement(sql);
            stmt.setString(1, sno);
            stmt.setString(2, cno);
            stmt.setString(3, grade);
            int i = 0;
            i = stmt.executeUpdate();
            if (i == 1) {
            	String s1 = "<script>alert('添加成功!');location.href = 'selectcourse.jsp?";
            	String s2 ="sno=" + sno;
            	out.println( s1 + s2 + "'</script>");
            } else {
            	String s1 = "<script>alert('添加失败!');location.href = 'addgrade.jsp?";
            	String s2 ="sno=" + sno;
            	out.println( s1 + s2 + "'</script>");
            }
            stmt.close();
        }
        
        stmt1.close();
        dbConn.close();
    %>
    
    <script type="text/javascript">
        function addgrade() {
        	location.href = "addgrade.jsp?sno=" + <%=request.getParameter("sno")%> ;
        }

    </script>
</body>
</html>
