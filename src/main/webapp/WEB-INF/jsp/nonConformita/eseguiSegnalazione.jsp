<%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <jsp:include page="../layout/pre-content.jsp;" />
            <!-- Form Start-->
            <form:form method="POST" modelAttribute="nc" action="salvaNC">

                <form:input type="hidden" value="0" path="codice" id="codice" />
                <!-- mettere type="hidden" -->
                <div class="col-sm-12 col-xl-6">
                    <div class="bg-light rounded h-100 p-4">
                        <div class="form-floating mb-3">

                            <h3>Codice Lotto</h3>
                            <form:input type="text" path="lotto" id="lotto" placeholder="codice lotto" />
                            <br/>
                            <h3>Descrizione</h3>
                            <form:input type="text" path="descrizione" id="descrizione" placeholder="descrizione" width="48" height="48" />
                            <br/>
                            <button type=" submit " class="btn btn-info m-2 ">Invia</button>
                        </div>
                    </div>
                </div>

                <!--dropdown list-->
                <form action="salvaNC" method="post">
                    Seleziona blabla:&nbsp;
                    <select name="Codice Lotto">
                                <c:forEach items="${listCategory}" var="codice lotto>
                                    <option value="${category.id}"></c:forEach>
                                        <c:if test="${category.id eq selectedCatId}">selected="selected"</c:if>
                                        >
                                        ${category.name}
                                    </option>
                                </c:forEach>
                            </select>
                    <br/><br/>
                    <input type="submit" value="Submit" />
                </form>

            </form:form>
            <!-- Form End -->
            <jsp:include page="../layout/post-content.jsp; " />