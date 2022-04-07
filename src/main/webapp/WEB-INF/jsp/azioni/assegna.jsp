<%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <jsp:include page="../layout/pre-content.jsp;" />
            <!-- Form Start-->
            <form:form method="POST" modelAttribute="assegnaUtility" action="../saveAssegna">

                <form:input type="hidden" value="${azione}" path="azione" id="azione" />
                <br/>
                <div class="col-md-10 offset-md-3">
                    <div class="col-sm-12 col-xl-6">
                        <div class="bg-light rounded h-100 p-4">
                            <div class="form-floating mb-3">

                                <select name="user" id="user" path="user">
                                <option value="0">INSERISCI</option>
                                <c:forEach items="${utenti}" var="u">
                                    <option value="${u.user}"> Utente: ${u.user}</option>
                                </c:forEach>
                            </select>
                                <button type="submit" class="btn btn-info m-2 ">Invia</button>
                            </div>
                        </div>
                    </div>
                </div>
            </form:form>
            <!-- Form End -->
            <jsp:include page="../layout/post-content.jsp; " />