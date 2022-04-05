<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <jsp:include page="../layout/pre-content.jsp;" />

    <!-- Table Start -->
    <div class="container-fluid pt-4 px-4">
        <h2>Tabella Azioni Assegnate</h2>
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>Codice</th>
                                    <th>Data Inizio</th>
                                    <th>Data Fine</th>
<<<<<<< HEAD
                                    <th>Descrizione</th>
                                    <th>Tipo</th>
                                    <th></th>
=======
                                    <th>Tipo</th>
                                    <th></th>
                                    <c:forEach items="${azioni}" var="a">
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${azioniSvolgimento}" var="a">
                                    </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td class="text-center">${a.codice}</td>
                                            <td class="text-center">${a.nc}</td>
                                            <td style="min-width:100px;">${a.dataInizio}</td>
                                            <td style="min-width:100px;">${a.dataFine}</td>
                                            <td>${a.descrizione}</td>
                                            <td>${a.tipo}</td>
                                            <form method="GET" action="info">
                                                <td>
                                                    <a href="<c:url value='/info/${a.codice}' />" class="btn btn-info m-2">INFO</a>
                                                </td>
                                            </form>
                                        </tr>
                                </c:forEach>
                                </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
        <br/>
        <h2>Tabella Azioni Concluse</h2>
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
<<<<<<< HEAD
                                    <th>Codice</th>
                                    <th>NC</th>
                                    <th>Data Inizio</th>
                                    <th>Data Fine</th>
                                    <th>Descrizione</th>
                                    <th>Tipo</th>
                                    <th></th>
=======
                                    <td value="">${a.codice}</td>
                                    <td style="min-width:100px;">${a.dataInizio}</td>
                                    <td style="min-width:100px;">${a.dataFine}</td>
                                    <td>${a.tipo}</td>
                                    <form method="GET" action="infoAzione">
                                        <td>
                                            <button name="codice" id="codice" value=${a.codice} class="btn btn-info m-2">INFO</button>
                                        </td>
                                    </form>
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${azioniConcluse}" var="a">
                                    <tr>
                                        <td class="text-center">${a.codice}</td>
                                        <td class="text-center">${a.nc}</td>
                                        <td style="min-width:100px;">${a.dataInizio}</td>
                                        <td style="min-width:100px;">${a.dataFine}</td>
                                        <td>${a.descrizione}</td>
                                        <td>${a.tipo}</td>
                                        <form method="GET" action="info">
                                            <td>
                                                <button name="codice" id="codice" value=${a.codice} class="btn btn-info m-2">INFO</button>
                                            </td>
                                        </form>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Table End -->

    <jsp:include page="../layout/post-content.jsp;" />