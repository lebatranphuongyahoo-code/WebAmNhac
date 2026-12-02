<%@ page contentType="text/html;charset=UTF-8" %>
<% request.setAttribute("pageTitle","Trang chủ"); %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<section class="hero"><h1>Khám phá âm nhạc Việt và thế giới</h1><p>Tìm bài hát, nghệ sĩ và album yêu thích của bạn.</p><a class="btn" href="${pageContext.request.contextPath}/baihat">Nghe nhạc ngay</a></section>
<h2>Bài hát mới</h2><div class="grid"><c:forEach var="b" items="${baiHatMoi}"><div class="card"><a href="${pageContext.request.contextPath}/baihat/detail?id=${b.id}"><c:out value="${b.tenBaiHat}"/></a><p><c:out value="${b.tenNgheSi}"/></p></div></c:forEach></div>
<h2>Top lượt nghe</h2><div class="grid"><c:forEach var="b" items="${topBaiHat}"><div class="card"><b><c:out value="${b.tenBaiHat}"/></b><span><c:out value="${b.luotNghe}"/> lượt nghe</span></div></c:forEach></div>
<h2>Nghệ sĩ nổi bật</h2><div class="grid"><c:forEach var="n" items="${nghesiNoiBat}"><div class="card"><a href="${pageContext.request.contextPath}/nghesi/detail?id=${n.id}"><c:out value="${n.tenNgheSi}"/></a></div></c:forEach></div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
