package com.rt.interceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.springframework.web.servlet.HandlerInterceptor;

public class LoginInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {

        // 🔹 Prevent caching of protected pages
    			response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    			response.setHeader("Pragma", "no-cache");
    			response.setDateHeader("Expires", 0);

    			HttpSession session1 = request.getSession(false);
    		    if (session1 != null) {
    		        session1.invalidate();
    		    }

        // 🔹 Session check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return false;
        }

        return true;
    }
}
