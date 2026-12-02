<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Bài hát yêu thích"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<h1>Bài hát yêu thích</h1>
<c:if test="${not empty error}"><p class="error"><c:out value="${error}"/></p></c:if>
<c:choose>
  <c:when test="${empty favorites}">
    <div class="card">Bạn chưa có bài hát yêu thích. <a href="${pageContext.request.contextPath}/baihat">Khám phá bài hát</a></div>
  </c:when>
  <c:otherwise>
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
                <input type="hidden" name="baihatId" value="${song.id}">
                <button class="btn btn-danger" type="submit">Bỏ yêu thích</button>
              </form>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>
  </c:otherwise>
</c:choose>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
