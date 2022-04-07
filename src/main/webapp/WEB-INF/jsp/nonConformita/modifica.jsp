<%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
        <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <jsp:include page="../layout/pre-content.jsp;" />
            <form:form method="POST" modelAttribute="nc" action="../salvaNC">
                <br/>
                <div class="col-md-10 offset-md-3">
                    <div class="container-fluid pt-4 px-4">
                        <div class="row g-4">
                            <div class="col-sm-12 col-xl-6">
                                <div class="bg-light rounded h-100 p-4">
                                    <h6 class="mb-4">Nuova Azione Preventiva</h6>

                                    <div class="mb-3">
                                        <label class="form-label">Codice Segnalazione</label>
                                        <form:input value="${nc.codice}" path="codice" id="codice" readonly="true" class="form-control" />
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Descrizione</label>
                                        <br/>
                                        <form:textarea value="${nc.descrizione}" path="descrizione" id="descrizione" placeholder="descrizione" width="48" height="48" class="form-control" />

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Stato</label>
                                        <select class="form-select" name="stato" id="stato" value="${nc.stato}">
                                                <c:forEach items="${stati}" var="st">
                                                <option ${nc.stato eq st ? 'selected' : '' } value="${st}">${st}</option>
                                                </c:forEach>
                                            </select>

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Data Segnalazione</label>
                                        <form:input value="${nc.dataSegnalazione}" type="date" path="dataSegnalazione" id="dataSegnalazione" readonly="true" class="form-control" />

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Data Fine Analisi</label>
                                        <form:input value="${nc.dataFineAnalisi}" type="date" path="dataFineAnalisi" id="dataFineAnalisi" class="form-control" />

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Risultato Analisi</label>
                                        <form:input value="${nc.risultatoAnalisi}" path="risultatoAnalisi" id="risultatoAnalisi" class="form-control" />

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Codice Lotto</label>
                                        <form:input value="${lotti.codice}" path="lotto" id="lotto" readonly="true" class="form-control" />
                                    </div>
                                    <button type="submit " class="btn btn-info m-2 ">Modifica</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </form:form>
            <jsp:include page="../layout/post-content.jsp; " />