<%@ page language="java" import="java.sql.*" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet"
	href="https://cdn.staticfile.org/twitter-bootstrap/4.3.1/css/bootstrap.min.css">
<title>个人学业预警信息管理系统</title>
</head>
<script type="text/javascript">
    function add() {
        location.href = "add.jsp";
    }
    function shouye() {
        location.href = "index.jsp";
    }
</script>
<style>
.form-control {
	width: 90%;
}
</style>
<body>
	<table class="table table-hover table-striped table-bordered table-sm"
		id="resultshow">
		<tr>
			<td colspan="7" align="center">
				<h1>SHZU个人学业预警信息管理系统</h1>
			</td>
		</tr>
		<tr>
			<td colspan="3" align="center">
				<button type="button" class="btn btn-info" onclick="add()">添加信息</button>
			</td>
			<td colspan="4" align="center">
				<button type="button" class="btn btn-info" onclick="shouye()">返回首页</button>
			</td>
		</tr>
		<tr>
			<td align="center">学号</td>
			<td align="center">姓名</td>
			<td align="center">性别</td>
			<td align="center">所在系</td>
			<td align="center">年级</td>
			<td align="center">预警</td>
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
            String content = request.getParameter("content");
            
            String way = request.getParameter("way");
            String sql1="select student.sno,sname,ssex,ssdept,sgrade,shome from student join home on student.sno=home.sno";
            if(content!=""&&"1".equals(way)){
                sql1 += " where student.sno like'%" + content + "%'";
            }else if(content!=""&&"2".equals(way)){
                sql1 += " where student.ssex like'%" + content + "%'";
            }else if(content!=""&&"3".equals(way)){
                sql1 += " where student.ssdept like'%" + content + "%'";
            }else if(content!=""&&"4".equals(way)){
                sql1 += " where student.sgrade like '%" + content + "%'";
            }else if(content!=""&&"5".equals(way)){
                sql1 += " where home.shome like '%" + content + "%'";
            }else if(content!=""&&"6".equals(way)){
                sql1 += " where student.sname like '%" + content + "%'";
            }else{
                sql1 ="select student.sno,sname,ssex,ssdept,sgrade,shome from student join home on student.sno=home.sno";
            }
            
            ResultSet rs1 = stmt.executeQuery(sql1); //执行查询语句
            //从结果集中读取各字段并输出
            while (rs1.next()) {
                out.println("<tr><td align='center'><a href='selectcourse.jsp?sno=" + rs1.getString(1) + "'>" + rs1.getString(1) + "</td><td align='center'>" + rs1.getString(2)
                        + "</td><td align='center'>" + rs1.getString(3) + "</td><td align='center'>" + rs1.getString(4)
                        + "</td><td align='center'>" + rs1.getString(5) + "</td><td align='center'>" + rs1.getString(6)
                        + "</td><td align='center'><a href='update.jsp?sno=" + rs1.getString(1)
                        + "'>修改</a>&nbsp;&nbsp;&nbsp;<a href='del.jsp?sno=" + rs1.getString(1)
                        + "' onclick = 'return del()'>删除</a></td></tr>");
            }
            //关闭操作
            rs1.close();
            stmt.close();
            dbConn.close();
        %>
	</table>
	<script>
        //删除确认
        function del() {
            if (!window.confirm('是否要删除数据??'))
                return false;
        }
    </script>
</body>
</html>
