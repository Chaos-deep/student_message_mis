<%@ page language="java" import="java.sql.*" pageEncoding="utf-8"%>
<html>
<head>
<meta charset="UTF-8">
<title>修改学生成绩信息</title>
</head>
<link rel="stylesheet"
	href="https://cdn.staticfile.org/twitter-bootstrap/4.3.1/css/bootstrap.min.css">
<style>
.container {
	width: 100%;
	height: 700px;
	position: relative;
	background: url("img/2.png") no-repeat center/cover;
}

.login {
	width: 500px;
	height: auto;
	background-color: white;
	position: absolute;
	top: 100px;
	left: 350px;
	border-radius: 8px;
}

label {
	float: left;
	width: 100px;
	margin-top: 7px;
	margin-right: 5px;
}

.form-control {
	width: 60%;
}

.logtip {
	padding-top: 20px;
	padding-bottom: 20px;
	border-bottom: 2px solid red;
	text-align: center;
}

.form-group {
	margin-left: 40px;
	margin-top: 20px;
}

.btn {
	height: 50px;
	width: 100px;
	float: left;
	border-radius: 10px;
}

.logbtn {
	margin-right: 20px;
}

.btnbag {
	margin-left: 140px;
	margin-right: 140px;
	height: 50px;
	overflow: hidden;
	margin-top: 30px;
	margin-bottom: 40px;
}
</style>

<body>
	<%
        String driverName = "com.microsoft.sqlserver.jdbc.SQLServerDriver"; //加载JDBC驱动
        String dbURL = "jdbc:sqlserver://localhost:1433; DatabaseName=student_message_mis";//连接服务器和数据库sample
        String userName = "sa"; //默认用户名
        String userPwd = "123456"; //密码
        Class.forName(driverName);
        Connection dbConn = DriverManager.getConnection(dbURL, userName, userPwd);
        Statement stmt = dbConn.createStatement();
        String sno = request.getParameter("sno");
        String cno = request.getParameter("cno");
        String sql = "select sc.sno,sc.cno,course.cname,sc.grade from sc join course on sc.cno = course.cno where sc.sno="+sno + "and sc.cno=" + cno;
        //out.println(sql);
        ResultSet rs = stmt.executeQuery(sql); //执行查询语句
        rs.next();
    %>
	<div class="container">
		<div class="login">
			<h2 class="logtip">修改成绩</h2>
			<form action="update_scsave.jsp" method="post" onsubmit="return check()">
				<div class="form-group">
					<label for="sno">学号</label> <input type="text" class="form-control"
						id="sno" name="sno" value="<%=rs.getString(1)%>"
						readonly="readonly">
				</div>
				<div class="form-group">
					<label for="sname">课程号</label> <input type="text"
						class="form-control" id="cno" name="cno"
						value="<%=rs.getString(2)%>"
						readonly="readonly">
				</div>
				<div class="form-group">
					<label for="sname">课程名</label> <input type="text"
						class="form-control" id="cname" name="cname"
						value="<%=rs.getString(3)%>"
						readonly="readonly">
				</div>
				<div class="form-group">
					<label for="ssdept">成绩</label> <input type="text"
						class="form-control" id="grade" name="grade"
						value="<%=rs.getString(4)%>">
				</div>
				<div class="btnbag">
					<input type="submit" class="btn btn-primary logbtn" value="确定">
					<input type="reset" class="btn btn-primary mangbtn" value="重置">
				</div>
			</form>
		</div>
	</div>
</body>
<script type="text/javascript">
    function check() {
        var grade = document.getElementById("grade").value;
        if (grade == "") {
            alert("成绩必填!");
            return false;
        }
        if (grade > 100 || grade <0) {
            alert("成绩在0~100之间!");
            return false;
        }
        return true;
    }
</script>
</html>
