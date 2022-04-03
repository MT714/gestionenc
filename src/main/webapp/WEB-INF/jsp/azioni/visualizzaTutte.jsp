<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <jsp:include page="../layout/pre-title.jsp;" />
    <title>Visualliza Tutte</title>
    <jsp:include page="../layout/pre-content.jsp;" />

    <!-- Table Start -->
    <div class="container-fluid pt-4 px-4">
        <h2>Tabella Azioni Reparto</h2>
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <div class="">
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>Codice</th>
                                    <th>Data Inizio</th>
                                    <th>Data Fine</th>
                                    <th>Tipo</th>
                                    <th></th>
                                    <c:forEach items="${azioni}" var="a">
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td value="">${a.codice}</td>
                                    <td style="min-width:100px;">${a.dataInizio}</td>
                                    <td style="min-width:100px;">${a.dataFine}</td>
                                    <td>${a.tipo}</td>
                                    <form method="GET" action="infoAzioni"> 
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