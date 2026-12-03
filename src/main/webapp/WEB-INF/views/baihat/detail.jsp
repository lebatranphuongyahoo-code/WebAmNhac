<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Chi tiết bài hát"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<article class="card">
  <header class="section-header">
    <div><span class="badge badge-neutral"><c:out value="${baiHat.tenTheLoai}"/></span><h1><c:out value="${baiHat.tenBaiHat}"/></h1></div>
    <c:choose>
      <c:when test="${not empty sessionScope.currentUser}">
        <form method="post" action="${pageContext.request.contextPath}/user/favorite/toggle">
          <input type="hidden" name="baihatId" value="${baiHat.id}">
          <button class="btn" type="submit">${favorite ? 'Bỏ yêu thích' : 'Thêm vào yêu thích'}</button>
        </form>
      </c:when>
      <c:otherwise><a class="btn btn-secondary" href="${pageContext.request.contextPath}/login">Đăng nhập để lưu bài hát</a></c:otherwise>
    </c:choose>
  </header>
  <div class="song-meta-list">
    <span>Thông tin bài hát</span>
    <span>Nghệ sĩ: <a href="${pageContext.request.contextPath}/nghesi/detail?id=${baiHat.nghesiId}"><c:out value="${baiHat.tenNgheSi}"/></a></span>
    <span>Album: <c:out value="${empty baiHat.tenAlbum ? 'Chưa cập nhật' : baiHat.tenAlbum}"/></span>
    <span><c:out value="${baiHat.luotNghe}"/> lượt nghe</span>
    <c:if test="${not empty baiHat.namSangTac}"><span>Năm sáng tác: <c:out value="${baiHat.namSangTac}"/></span></c:if>
    <c:if test="${not empty baiHat.thoiLuongText}"><span>Thời lượng: <c:out value="${baiHat.thoiLuongText}"/></span></c:if>
  </div>
  <h2>Lời bài hát</h2>
  <c:choose>
    <c:when test="${not empty baiHat.loiBaiHat}"><div class="lyrics-box"><c:out value="${baiHat.loiBaiHat}"/></div></c:when>
    <c:otherwise><p class="empty-state">Chưa có lời bài hát.</p></c:otherwise>
  </c:choose>
  <c:if test="${not empty baiHat.linkNghe}">
    <details class="card">
      <summary>Nghe thêm trên YouTube</summary>
      <div class="video-wrap"><iframe src="${fn:escapeXml(baiHat.linkNghe)}" title="Nghe ${fn:escapeXml(baiHat.tenBaiHat)} trên YouTube" loading="lazy" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe></div>
    </details>
  </c:if>
</article>
<p><a href="${pageContext.request.contextPath}/baihat">← Về danh sách bài hát</a></p>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
