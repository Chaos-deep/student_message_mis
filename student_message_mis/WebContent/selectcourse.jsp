<%@ page language="java" import="java.sql.*" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet"
	href="https://cdn.staticfile.org/twitter-bootstrap/4.3.1/css/bootstrap.min.css">
<title>个人学业预警信息管理系统</title>
</head>

<style>
.form-control {
	width: 90%;
}
</style>
<body>
  <% String sno; %>
	<table class="table table-hover table-striped table-bordered table-sm"
		id="resultshow">
		<tr>
			<td colspan="7" align="center">
				<h1>SHZU个人学业预警信息管理系统</h1>
			</td>
		</tr>
		<tr>
		    <td>
		    <td colspan="3" align="center">
				<button type="button" class="btn btn-info" onclick="addgrade()">添加成绩</button>
		    </td>
			<td colspan="4" align="center">
				<button type="button" class="btn btn-info" onclick="shouye()">返回首页</button>
			</td>
		</tr>
		<tr>
			<td align="center">学号</td>
			<td align="center">课程号</td>
			<td align="center">课程名</td>
			<td align="center">课程学分</td>
			<td align="center">成绩</td>
			<td align="center">操作</td>
		</tr>
		<%
            String driverName = "com.microsoft.sqlserver.jdbc.SQLServerDriver"; //加载JDBC驱动  
            String dbURL = "jdbc:sqlserver://localhost:1433; DatabaseName=student_message_mis";//连接服务器和数据库sample   
            String userName = "sa"; //默认用户名   
            String userPwd = "123456"; //密码      
            Class.forName(driverName);
            Connection dbConn = DriverManager.getConnection(dbURL, userName, userPwd);
            Statement stmt = dbConn.createStatement();
            request.setCharacterEncoding("utf-8");
            sno = request.getParameter("sno");

            String sql1="select sc.sno,sc.cno,course.cname,course.credit,sc.grade from course join sc on course.cno=sc.cno where sc.sno=" + sno;
            
            
            ResultSet rs1 = stmt.executeQuery(sql1); //执行查询语句
            //从结果集中读取各字段并输出
            while (rs1.next()) {
                String id = rs1.getString(1);
                out.println("<tr><td align='center'>" + rs1.getString(1) + "</td><td align='center'>" + rs1.getString(2)
                        + "</td><td align='center'>" + rs1.getString(3) + "</td><td align='center'>" + rs1.getString(4)
                        + "</td><td align='center'>" + rs1.getString(5)
                        +  "</td><td align='center'><a href='update_sc.jsp?sno=" + rs1.getString(1) + "&cno=" + rs1.getString(2)
                        + "'>修改</a>&nbsp;&nbsp;&nbsp;<a href='del_sc.jsp?sno=" + rs1.getString(1) + "&cno=" + rs1.getString(2)
                        + "' onclick = 'return del()'>删除</a></td></tr>");
            }
            //关闭操作
            rs1.close();
            stmt.close();
            dbConn.close();
        %>
	</table>
	<script type="text/javascript">
        //删除确认
        function del() {
            if (!window.confirm('是否要删除数据??'))
                return false;
        }
        function addgrade() {
        	location.href = "addgrade.jsp?sno=" + <%=request.getParameter("sno")%> ;
        }
        function shouye() {
            location.href = "index.jsp";
        }
    </script>
</body>

</html>
