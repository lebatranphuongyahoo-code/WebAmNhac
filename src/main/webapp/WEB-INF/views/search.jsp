<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle","Tìm kiếm"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h1>Kết quả tìm kiếm</h1>
<p>Từ khóa: <strong><c:out value="${q}"/></strong></p>
<h2>Bài hát</h2>
<c:choose>
  <c:when test="${empty baiHats}"><p>Không tìm thấy bài hát nào khớp với từ khóa này.</p></c:when>
  <c:otherwise>
    <c:forEach var="b" items="${baiHats}">
      <div class="card">
        <a href="${pageContext.request.contextPath}/baihat/detail?id=${b.id}"><c:out value="${b.tenBaiHat}"/></a>
        · <c:out value="${b.tenNgheSi}"/> · <c:out value="${b.tenTheLoai}"/>
      </div>
    </c:forEach>
  </c:otherwise>
</c:choose>
<h2>Nghệ sĩ</h2>
<c:choose>
  <c:when test="${empty ngheSis}"><p>Không tìm thấy nghệ sĩ nào khớp với từ khóa này.</p></c:when>
  <c:otherwise>
    <c:forEach var="n" items="${ngheSis}">
      <div class="card"><a href="${pageContext.request.contextPath}/nghesi/detail?id=${n.id}"><c:out value="${n.tenNgheSi}"/></a> · <c:out value="${n.quocGia}"/></div>
    </c:forEach>
  </c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
