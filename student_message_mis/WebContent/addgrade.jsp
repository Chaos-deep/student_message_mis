<%@ page contentType="text/html; charset=utf-8" import="java.sql.*"%>
<html>
<head>
<meta charset="UTF-8">
<title>添加学生成绩</title>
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

.btnbag {
	margin-left: 200px;
	margin-right: 200px;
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
			<h2 class="logtip">学生成绩</h2>
			<form action="addgradesave.jsp" method="post" onsubmit="return check()">
			
				<div class="form-group">
					<label for="sno">学号</label> <input type="text" class="form-control"
						id="sno" name="sno" value="<%=sno%>"
						readonly="readonly">
				</div>
				
				<div class="form-group">
					<label for="cno">课程名</label> <select name="cno" id="cno"
						class="form-control">
						<option value="">--请选择--</option>
						<option value="1">数据库</option>
						<option value="2">数学</option>
						<option value="3">信息系统</option>
						<option value="4">操作系统</option>
						<option value="5">数据结构</option>
						<option value="6">数据处理</option>
						<option value="7">PASCAL语言</option>
					</select>
				</div>
				
				<div class="form-group">
				  <label for="grade">成绩</label> <input type="text" class="form-control"
						id="grade" name="grade">
				</div>
				
				<div class="btnbag">
					<input type="submit" class="btn btn-primary logbtn" value="确定">
				</div>
			</form>
		</div>
	</div>
</body>
<script type="text/javascript">
    function check() {
        var grade = document.getElementById("grade").value;
        var sname = document.getElementById("cno").value;
        if ( (cno == "")) {
            alert("课程号必填!");
            return false;
        }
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

