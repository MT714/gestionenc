<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<<<<<<< HEAD

=======
            <jsp:include page="../layout/pre-title.jsp;" />
            <title>Visualliza Info</title>
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20
            <jsp:include page="../layout/pre-content.jsp;" />

            <div class="container-fluid pt-4 px-4">
                <div class="row g-4">
                    <!--DIV VUOTI PER LA GRAFICA-->
                    <div class="col-sm-6 col-xl-3">
                        <div>
                            <div>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6 col-xl-3">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <div class="ms-3">
                                <p class="mb-2">Codice</p>
                                <h6 class="mb-0">${azione.codice}</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6 col-xl-3">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <div class="ms-3">
                                <p class="mb-2">NC</p>
                                <h6 class="mb-0">${azione.nc}</h6>
                            </div>
                        </div>
                    </div>
                    <!--DIV VUOTI PER LA GRAFICA-->
                    <div class="col-sm-6 col-xl-3">
                        <div>
                            <div>
                            </div>
                        </div>
                    </div>
                    <!--DIV VUOTI PER LA GRAFICA-->
                    <div class="col-sm-6 col-xl-3">
                        <div>
                            <div>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6 col-xl-3">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <div class="ms-3">
                                <p class="mb-2">Data Inizio</p>
                                <h6 class="mb-0">${azione.dataInizio}</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6 col-xl-3">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <div class="ms-3">
                                <p class="mb-2">Data Fine</p>
                                <h6 class="mb-0">${azione.dataFine}</h6>
                            </div>
                        </div>
                    </div>
                    <!--DIV VUOTI PER LA GRAFICA-->
                    <div class="col-sm-6 col-xl-3">
                        <div>
                            <div>
                            </div>
                        </div>
                    </div>
                    <!--DIV VUOTI PER LA GRAFICA-->
                    <div class="col-sm-6 col-xl-3">
                        <div>
                            <div>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6 col-xl-3">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <div class="ms-3">
                                <p class="mb-2">Descrizione</p>
                                <h6 class="mb-0">${azione.descrizione}</h6>
                            </div>
                        </div>
                    </div>

                    <div class="col-sm-6 col-xl-3">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <div class="ms-3">
                                <p class="mb-2">Risultato</p>
                                <h6 class="mb-0">${azione.risultato}</h6>
                            </div>
                        </div>
                    </div>
                    <!--DIV VUOTI PER LA GRAFICA-->
                    <div class="col-sm-6 col-xl-3">
                        <div>
                            <div>
                            </div>
                        </div>
                    </div>
                    <!--DIV VUOTI PER LA GRAFICA-->
                    <div class="col-sm-6 col-xl-3">
                        <div>
                            <div>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6 col-xl-3">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <div class="ms-3">
                                <p class="mb-2">Tipo</p>
                                <h6 class="mb-0">${azione.tipo}</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6 col-xl-3">
<<<<<<< HEAD
                        <div>
                            <div>
                            </div>
                        </div>
                    </div>
                    <c:if test="${!conclusa}">
                        <!--DIV VUOTI PER LA GRAFICA-->
                        <div class="col-sm-6 col-xl-3">
                            <div>
                                <div>
                                </div>
                            </div>
                        </div>
                        <!--DIV VUOTI PER LA GRAFICA-->
                        <div class="col-sm-6 col-xl-3">
                            <div>
                                <div>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6 col-xl-3">
                            <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                                <form method="GET" action="assegna">
                                    <button name="codice" id="codice" value=${azione.codice} class="btn btn-info m-2">Assegna</button>
                                </form>
                            </div>
                        </div>
                        <div class="col-sm-6 col-xl-3">
                            <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                                <form method="GET" action="modifica">
                                    <a href="<c:url value='/edit/${azione.codice}' />" class="btn btn-info m-2">Modifica</a>
                                </form>
                            </div>
                        </div>
                    </c:if>
                    <!--DIV VUOTI PER LA GRAFICA-->
                    <div class="col-sm-6 col-xl-3">
                        <div>
                            <div>
                            </div>
                        </div>
                    </div>
                    <!--DIV VUOTI PER LA GRAFICA-->
                    <div class="col-sm-6 col-xl-3">
                        <div>
                            <div>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6 col-xl-6">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <div class="ms-3">
                                <table class="table table-responsive">
                                    <thead>
                                        <tr>
                                            <th>Utente</th>
                                            <th></th>
                                            <th>Email</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${azione.utenti}" var="a">
                                            </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <td class="text-center">${a.user}</td>
                                                    <td></td>
                                                    <td class="text-center">${a.email}</td>
                                                </tr>
                                        </c:forEach>
                                        </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
=======
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <div class="ms-3">
                                <p class="mb-2">Utente</p>
                                <h6 class="mb-0"></h6>
                            </div>
                        </div>
                    </div>
                    <!--DIV VUOTI PER LA GRAFICA-->
                    <div class="col-sm-6 col-xl-3">
                        <div>
                            <div>
                            </div>
                        </div>
                    </div>
                    <!--DIV VUOTI PER LA GRAFICA-->
                    <div class="col-sm-6 col-xl-3">
                        <div>
                            <div>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6 col-xl-3">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <form method="GET" action="assegna">
                                <button name="codice" id="codice" value=${azione.codice} class="btn btn-info m-2">Assegna</button>
                            </form>
                        </div>
                    </div>
                    <div class="col-sm-6 col-xl-3">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <form method="GET" action="modifica">
                                <button name="codice" id="codice" value=${azione.codice} class="btn btn-info m-2">Modifica</button>
                            </form>
                        </div>
                    </div>
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20
                </div>
            </div>
            <!-- Form End -->

            <jsp:include page="../layout/post-content.jsp;" />