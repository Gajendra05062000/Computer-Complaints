<%@ page language="java" pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

<style>
body {
    margin: 0;
    padding: 0;
    
}

.header-complaint {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 10px 25px;
    background: #ffece6;
    color: black;
    box-shadow: 0 3px 12px rgba(0,0,0,0.3);
    width:100%;
            border-bottom: 3px solid #007bff;

        
}
.header-complaint h1 {
    color: 	#00B140;
    font-weight: 700;
}
.header-complaint h2 {
    color: #ff0000;
    font-weight: 700;
}
.header-complaint .logo {
    height: 70px;
}

.header-center {
    text-align: center;
    flex: 1;
}

.header-center h1 {
    margin: 0;
    font-size: 26px;
    letter-spacing: 1px;
    font-weight: bold;
}

.header-center h2 {
    margin: 0;
    font-size: 16px;
    font-weight: normal;
    opacity: 0.9;
}

.header-user {
    font-size: 13px;
    text-align: right;
    line-height: 1.5;
}
.header-user a {
    color: black;
    text-decoration: none;
    font-weight: bold;
}
.header-user a:hover {
    text-decoration: underline;
}
</style>

<div class="header-complaint">

    <!-- Left Logo -->
    <div>
        <html:link action="homeLink.do"><img src="/ComputerItem/images/logo2.png" class="logo" alt="NFL Logo"></html:link>
    </div>

    <!-- Center Title -->
    <div class="header-center">
        <h1>COMPUTER COMPLAINT MANAGEMENT SYSTEM</h1>
        <h2>NATIONAL FERTILIZERS LIMITED, PANIPAT UNIT</h2>
    </div>

    <!-- Right Logo + User -->
    <div class="header-user">
        <div>

<logic:present name="username" scope="session">
    <div>
        <span>Welcome, </span>
        <strong><bean:write name="username" scope="session" /></strong>
    </div>
</logic:present>        </div>
        <div>
            <%= new java.text.SimpleDateFormat("EEE, dd MMM yyyy").format(new java.util.Date()) %>
        </div>

    </div>

</div>
