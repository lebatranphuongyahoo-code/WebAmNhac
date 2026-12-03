<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Bài hát yêu thích"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<%@ include file="/WEB-INF/views/user/_favorite-notice.jspf" %>

<div class="section-header"><div><h1>Bài hát yêu thích</h1><p class="muted">Những giai điệu bạn đã lưu lại.</p></div></div>
<c:choose>
  <c:when test="${not empty error}"><p class="alert alert-error" role="alert"><c:out value="${error}"/></p></c:when>
  <c:when test="${empty favorites}">
    <div class="empty-state">Bạn chưa có bài hát yêu thích.<p><a class="btn" href="${pageContext.request.contextPath}/baihat">Khám phá bài hát</a></p></div>
  </c:when>
  <c:otherwise>
    <div class="table-wrap">
      <table>
        <thead><tr><th>Bài hát</th><th>Nghệ sĩ</th><th>Thể loại</th><th>Thao tác</th></tr></thead>
        <tbody>
          <c:forEach var="song" items="${favorites}">
            <tr>
              <td><a href="${pageContext.request.contextPath}/baihat/detail?id=${song.id}"><c:out value="${song.tenBaiHat}"/></a></td>
              <td><a href="${pageContext.request.contextPath}/nghesi/detail?id=${song.nghesiId}"><c:out value="${song.tenNgheSi}"/></a></td>
              <td><c:out value="${song.tenTheLoai}"/></td>
              <td>
                <form method="post" action="${pageContext.request.contextPath}/user/favorite/toggle">
                  <%@ include file="/WEB-INF/views/common/csrf.jspf" %>
                  <input type="hidden" name="from" value="favorites">
                  <input type="hidden" name="baihatId" value="${song.id}">
                  <button class="btn btn-danger btn-sm" type="submit">Bỏ yêu thích</button>
                </form>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </c:otherwise>
</c:choose>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
