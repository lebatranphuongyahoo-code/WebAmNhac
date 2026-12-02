<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Trang chủ"); %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<h1>Khung dự án đã chạy</h1>
<p>Trang này chỉ để kiểm tra: <code>Servlet → JSP → CSS → Database</code>.</p>
<div class="card">
  <b>Trạng thái kết nối CSDL:</b><br>
  <code>${dbStatus}</code>
</div>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
