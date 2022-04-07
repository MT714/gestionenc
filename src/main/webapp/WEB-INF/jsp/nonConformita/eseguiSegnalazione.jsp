<%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <jsp:include page="../layout/pre-content.jsp;" />
            <!-- Form Start-->
            <form:form method="POST" modelAttribute="nc" action="salvaNC">

                <form:input type="hidden" value="0" path="codice" id="codice" />
                <form:input type="hidden" value="${nc.utente}" path="utente" id="utente" />
                <br/>
                <div class="col-md-10 offset-md-3">
                    <div class="container-fluid pt-4 px-4">
                        <div class="row g-4">
                            <div class="col-sm-12 col-xl-6">
                                <div class="bg-light rounded h-100 p-4">
                                    <h6 class="mb-4">Nuova Segnalazione</h6>

                                    <div class="mb-3">
                                        <label class="form-label">Descrizione</label>
                                        <form:textarea value="${azione.descrizione}" path="descrizione" id="descrizione" class="form-control" width="48" height="48" />

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Tipo</label>
                                        <br/>
                                        <select class="form-select" name="lotto" id="lotto">
                                                    <option value="0">INSERISCI</option>
                                                        <c:forEach items="${lotti}" var="o">
                                                <option value="${o.codice}"> Codice: ${o.codice}, Prodotto: ${o.prodotto.nome}</option>
                                            </c:forEach>
                                    </select>

                                    </div>
                                    <button type="submit " class="btn btn-info m-2 ">Modifica</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </form:form>
            <!-- Form End -->
            <jsp:include page="../layout/post-content.jsp; " />