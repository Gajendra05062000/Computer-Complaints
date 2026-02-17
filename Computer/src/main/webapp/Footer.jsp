<%@ page language="java" import="java.util.*" pageEncoding="ISO-8859-1"%>

<style>
    /* Footer Container */
    .app-footer {
    background-color: 	#447400; 
        width: 100%;
        border-bottom: 1px solid rgba(255,255,255,0.1);
        margin:0;
    	padding:0;
        width: 100%;
        border-top: 1px solid #e2e8f0; /* Subtle line to separate from content */
        padding: 10px 0;
        margin-top: auto; /* Pushes footer to bottom in flex layouts */
        color: white !important;
        
    }

    .footer-content {
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 10px;

        font-family: 'Segoe UI', Arial, sans-serif;
        font-size: 13px;
        font-weight: 500;
    }

    .footer-brand {

        font-weight: 600;
    }

    .footer-separator {
        color: #cbd5e1;
    }


    
</style>

<footer class="app-footer">
    <div class="footer-content">
        <span class="footer-brand">NFL Panipat</span>
        <span class="footer-separator">|</span>
        <span>&copy; <%= java.util.Calendar.getInstance().get(java.util.Calendar.YEAR) %> IT Department</span>
    </div>
</footer>