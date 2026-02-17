<%@ page language="java" pageEncoding="ISO-8859-1"%>



<html> 
	<head>
	<title>
      <bean:message key="welcome.title" />
    </title>
        <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
			    background: #ffece6;
			
        }

        /* Header */
        .top-header {


            color: #fff;
            display: flex;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.2);
            width:100%;

            margin: 0;
    		padding: 0;
        }

.layout {
    display: flex;
    flex-direction: column; /* Content below header */
    flex: 1;         
    align-items: center;     /* Center horizontally */
    justify-content: center; /* Center vertically */
    margin-top:5%;
    
}


        }

/* Content Area */
.content {
    display: flex;
    flex-direction: column;
    align-items: center;     /* Horizontal center */
    justify-content: center; /* Vertical center */
    min-height: calc(100vh - 200px); /* Adjust for header & footer */

}


.content-box {

    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    margin: 0 auto;

    /* BOTH DIRECTIONS SCROLLABLE */
	overflow:auto;
    max-width: 100%;           /* Constrains width to the screen size */
    max-height: 70vh;          /* Limits height so the footer stays visible (adjust as needed) */
    
    /* PREVENT LAYOUT COMPRESSION */
    display: block;            /* Ensures the div behaves as a block container */
 /* Subtle border to define the scrollable area */
}

/* Optional: Modern Slim Scrollbars */
.content-box::-webkit-scrollbar {
    width: 10px;                /* Vertical scrollbar width */
    height: 8px;               /* Horizontal scrollbar height */
}

.content-box::-webkit-scrollbar-track {
    background: #f8f9fc;
    border-radius: 10px;
}

.content-box::-webkit-scrollbar-thumb {
    background: #cbd5e1;       /* Professional slate color */
    border-radius: 10px;
    border: 2px solid #f8f9fc; /* Creates a padding effect */
}

.content-box::-webkit-scrollbar-thumb:hover {
    background: #94a3b8;
}

.page-title {
    font-size: 24px;
    font-weight: bold;
    color: #1e3c72;
    margin-bottom: 5px;
}

.page-subtitle {
    font-size: 14px;
    color: #666;
    margin-bottom: 25px;
}

        /* Footer */
        .footer {

            position: fixed;
            bottom: 0;
            width: 100%;
        }
        .login-card {
    background: #ffffff;
    padding: 30px 40px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.15);
    width: 420px;
    margin-top: 40px;
	align-items: center;    
    justify-content: center; 
    border-top: 3px solid #007bff;
}

.login-title {
    text-align: center;
    font-size: 22px;
    color: #1e3c72;
    margin-bottom: 5px;
}

.login-subtitle {
    text-align: center;
    font-size: 13px;
    color: #666;
    margin-bottom: 20px;
}

.login-table {
    width: 100%;
}

.login-table td {
    padding: 8px;
    font-size: 14px;
}

.input-box {
    width: 100%;
    padding: 8px;
    border-radius: 6px;
    border: 1px solid #ccc;
}

.input-box:focus {
    border-color: #1e3c72;
    outline: none;
}

.btn-primary {
    background: #1e3c72;
    color: white;
    border: none;
    padding: 8px 18px;
    border-radius: 6px;
    cursor: pointer;
}

.btn-secondary {
    background: #c0392b;
    color: white;
    border: none;
    padding: 8px 18px;
    border-radius: 6px;
    margin-left: 10px;
    cursor: pointer;
}

.error {
    color: maroon;
    font-size: 12px;
}

.error-center {
    color: maroon;
    text-align: center;
    font-weight: bold;
}
    .brand-logo img {
    margin-left:40%;
        height: 80px;
        margin-bottom: 10px;
    }

    .brand-title {
    text-align:center;
 
    
        font-size: 15px;
    }

        
    </style>
	</head>
	
	
<body>

<!-- Header -->
<div class="top-header">
    <%@ include file="/Header.jsp" %>
</div>

<div class="layout">

    <div class="content">

        <div class="login-card">
        		    <div class="brand-logo">
        <img src="<%=request.getContextPath()%>/form/logo2.png" alt="NFL Logo">
    </div>

    <!-- COMPANY -->
    <div class="brand-title">
        National Fertilizers Limited<br>
          Panipat Unit
    </div>
            <h2 class="login-title">Computer Complaint Management System</h2>
            

            <html:form action="/userLogin" method="Post">  

                <table class="login-table">
                    <tr>
                        <td><bean:message key="login.user"/></td>
                        <td>
                            <html:text property="userid" styleClass="input-box"/>
                            <div class="error"><html:errors property="userid"/></div>
                        </td>
                    </tr>
                    <tr>
                        <td><bean:message key="login.password"/></td>
                        <td>
                            <html:password property="password" styleClass="input-box"/>
                            <div class="error"><html:errors property="password"/></div>
                        </td>
                    </tr>

                    <logic:equal name="InvalidUser" value="InvalidUserIdPass">
                        <tr>
                            <td colspan="2" class="error-center">
                                Invalid User ID or Password
                            </td>
                        </tr>
                    </logic:equal>

                    <tr>
                        <td colspan="2" align="center">
                            <html:submit styleClass="btn-primary">
                                <bean:message key="button.save"/>
                            </html:submit>

                            <html:reset styleClass="btn-secondary">
                                <bean:message key="button.reset"/>
                            </html:reset>
                        </td>
                    </tr>
                </table>
                <p class="login-subtitle">For optimal performance, use the latest version of Ulaa Browser.</p>
				
            </html:form>
        </div>

    </div>
</div>

<!-- Footer -->
<div class="footer">
    <%@ include file="/Footer.jsp" %>
</div>

</body>

</html>

