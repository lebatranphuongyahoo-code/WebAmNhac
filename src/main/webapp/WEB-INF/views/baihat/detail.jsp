<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle","Chi tiết bài hát"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="card">
  <h1><c:out value="${baiHat.tenBaiHat}"/></h1>
  <p>Nghệ sĩ: <a href="${pageContext.request.contextPath}/nghesi/detail?id=${baiHat.nghesiId}"><c:out value="${baiHat.tenNgheSi}"/></a></p>
  <p>Album: <c:out value="${baiHat.tenAlbum}"/> · Thể loại: <c:out value="${baiHat.tenTheLoai}"/></p>
  <p>Lượt nghe: <c:out value="${baiHat.luotNghe}"/><c:if test="${not empty baiHat.namSangTac}"> · Năm sáng tác: <c:out value="${baiHat.namSangTac}"/></c:if><c:if test="${not empty baiHat.thoiLuongText}"> · Thời lượng: <c:out value="${baiHat.thoiLuongText}"/></c:if></p>
  <c:if test="${not empty baiHat.linkNghe}">
    <iframe title="Nghe bài hát" width="100%" height="315" src="${fn:escapeXml(baiHat.linkNghe)}" allowfullscreen></iframe>
  </c:if>
  <h3>Lời bài hát</h3>
  <div style="white-space:pre-line"><c:out value="${baiHat.loiBaiHat}"/></div>
  <c:choose>
    <c:when test="${not empty sessionScope.currentUser}">
      <form method="post" action="${pageContext.request.contextPath}/user/favorite/toggle">
        <input type="hidden" name="baihatId" value="${baiHat.id}">
        <button class="btn">${favorite ? 'Bỏ yêu thích' : 'Yêu thích'}</button>
      </form>
    </c:when>
    <c:otherwise><p><a href="${pageContext.request.contextPath}/login">Đăng nhập để thêm yêu thích</a></p></c:otherwise>
  </c:choose>
</div>
<p><a href="${pageContext.request.contextPath}/baihat">← Về danh sách bài hát</a></p>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
