<%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
        <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <jsp:include page="../layout/pre-content.jsp;" />
            <form:form method="POST" modelAttribute="nc" action="../salvaNC">
                <br/>

                <div class="col-sm-12 col-xl-6">
                    <div class="bg-light rounded h-100 p-4">
                        <div class="form-floating mb-3">
                            <h5>Codice Segnalazione</h5>
                            <form:input value="${nc.codice}" path="codice" id="codice" readonly="true" class="bg-light" />
                            <h5>Descrizione</h5>
                            <form:textarea value="${nc.descrizione}" path="descrizione" id="descrizione" placeholder="descrizione" width="48" height="48" />
                            <br/>
                            <h5>Stato</h5>
                            <select name="stato" id="stato" value="${nc.stato}">
                                <c:forEach items="${stati}" var="st">
                                <option ${nc.stato eq st ? 'selected' : '' } value="${st}">${st}</option>
                                </c:forEach>
                            </select>
                            <br/>
                            <h5>Data Segnalazione</h5>
                            <form:input value="${nc.dataSegnalazione}" type="date" path="dataSegnalazione" id="dataSegnalazione" readonly="true" class="bg-light" />
                            <h5>dataFineAnalisi</h5>
                            <form:input value="${nc.dataFineAnalisi}" type="date" path="dataFineAnalisi" id="dataFineAnalisi" />
                            <br/>
                            <h5>risultatoAnalisi</h5>
                            <form:input value="${nc.risultatoAnalisi}" path="risultatoAnalisi" id="risultatoAnalisi" />
                            <br/>
                            <h5>Codice Lotto</h5>
                            <form:input value="${lotti.codice}" path="lotto" id="lotto" readonly="true" class="bg-light" />
                            <br/>

                            <button type="submit " class="btn btn-info m-2 ">Modifica</button>
                        </div>
                    </div>
                </div>
            </form:form>
            <jsp:include page="../layout/post-content.jsp; " />