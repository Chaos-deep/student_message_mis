<%@ page language="java" import="java.sql.*" pageEncoding="utf-8"%>
<html>
<head>
<meta charset="UTF-8">
<title>修改学生信息</title>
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
        String sql = "select student.sno,sname,ssdept,shome from student join home on student.sno=home.sno where student.sno="+sno;
        //out.println(sql);
        ResultSet rs = stmt.executeQuery(sql); //执行查询语句
        rs.next();
    %>
	<div class="container">
		<div class="login">
			<h2 class="logtip">修改信息</h2>
			<form action="updatesave.jsp" method="post" onsubmit="return check()">
				<div class="form-group">
					<label for="sno">学号</label> <input type="text" class="form-control"
						id="sno" name="sno" value="<%=rs.getString(1)%>"
						readonly="readonly">
				</div>
				<div class="form-group">
					<label for="sname">姓名</label> <input type="text"
						class="form-control" id="sname" name="sname"
						value="<%=rs.getString(2)%>">
				</div>
				<div class="form-group">
					<label for="ssex">性别</label> <select name="ssex" id="ssex"
						class="form-control">
						<option value="">--请选择--</option>
						<option value="男">男</option>
						<option value="女">女</option>
					</select>
				</div>
				<div class="form-group">
					<label for="ssdept">所在系</label> <input type="text"
						class="form-control" id="ssdept" name="ssdept"
						value="<%=rs.getString(3)%>">
				</div>
				<div class="form-group">
					<label for="sgrade">年级</label> <select name="sgrade" id="sgrade"
						class="form-control">
						<option value="">--请选择--</option>
						<option value="2017级">2017级</option>
						<option value="2018级">2018级</option>
						<option value="2019级">2019级</option>
						<option value="2020级">2020级</option>
						<option value="2021级">2021级</option>
						<option value="2022级">2022级</option>
					</select>
				</div>
				<div class="form-group">
					<label for="shome">预警等级</label> <input type="text" class="form-control"
						id="shome" name="shome" value="<%=rs.getString(4)%>"
						readonly="readonly">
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
        var sno = document.getElementById("sno").value;
        var sname = document.getElementById("sname").value;
        if ((sno == "") || (sname == "")) {
            alert("学号/姓名必填!");
            return false;
        }
        return true;
    }
</script>
</html>
