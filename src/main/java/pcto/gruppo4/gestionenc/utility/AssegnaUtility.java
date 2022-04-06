package pcto.gruppo4.gestionenc.utility;

import java.io.Serializable;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
public class AssegnaUtility implements Serializable {

    private String user;

    private long azione;

    public AssegnaUtility(long codice) {
        this.azione = codice;
    }
}