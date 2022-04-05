<%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <jsp:include page="../layout/pre-content.jsp;" />
            <!-- Form Start-->
            <form:form method="POST" modelAttribute="nc" action="salvaNC">

                <form:input type="hidden" value="0" path="codice" id="codice" />
                <br/>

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
            </form:form>
            <!-- Form End -->
            <jsp:include page="../layout/post-content.jsp; " />




            <!-- <form action="salvaNC" method="post">
                            Seleziona blabla:&nbsp;
                            <select name="Codice Lotto">
                                <c:forEach items="${lotto}" var="Codice Lotto" placeholder="codice lotto">
                                    <option value="${lotto.codice}"
                                        <c:if test="${lotto.id eq selectedCatId}">selected="selected"</c:if>
                                        >
                                        ${lotto.name}
                                    </option>
                                </c:forEach>
                            </select>
                            <br/><br/>
                            <button type=" submit " class="btn btn-info m-2 ">Invia</button>
                        </form> -->