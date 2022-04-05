<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
        <jsp:include page="../layout/pre-content.jsp;" />
        <!-- Form Start-->
        <div class="col-sm-12 col-xl-6">
            <div class="bg-light rounded h-100 p-4">
                <div class="form-floating mb-3">
                    <form method="POST" action="visualliza">

                        <label for="lotto">codice lotto: </label>
                        <input type="text" path="lotto" id="lotto" />
                        <label for="descrizione">descrizione: </label>
                        <input type="text" path="descrizione" id="descrizione" />
                        <label for="reparto">reparto: </label>
                        <input type="text" path="reparto" id="reparto" />
                        <label for="fornitore">fornitore: </label>
                        <input type="text" path="fornitore" id="fornitore" />
                        <button name="codice" id="codice" value=${codice} class="btn btn-info m-2">Invia</button>
                    </form>
                </div>
            </div>
        </div>
        <!-- Form End -->
        <jsp:include page="../layout/post-content.jsp;" />