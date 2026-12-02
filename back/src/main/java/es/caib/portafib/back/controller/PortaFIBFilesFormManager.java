package es.caib.portafib.back.controller;

import es.caib.portafib.persistence.FitxerJPA;
import es.caib.portafib.model.entity.Fitxer;

import org.fundaciobit.genapp.common.filesystem.IFileManager;
import org.fundaciobit.genapp.common.web.controller.FilesFormManager;

/**
 * Gestiona Multiples Fitxers d'un Form
 * 
 * @author anadal
 * 
 */
public class PortaFIBFilesFormManager extends FilesFormManager<Fitxer> {

    @Deprecated
    public PortaFIBFilesFormManager(IFileManager<Fitxer> fitxerEjb) {
        super(fitxerEjb);
    }

    public PortaFIBFilesFormManager(IFileManager<Fitxer> fitxerEjb, String formClassName) {
        super(fitxerEjb, formClassName);
    }

    @Override
    public FitxerJPA createEmptyFile() {
        FitxerJPA f = new FitxerJPA();

        String info;
        if (formClassName != null) {
            info = "Form: " + this.formClassName + " - ";
        } else {
            info = this.getClass().getName();
        }

        f.setDescripcio("PFMC::createEmptyFile() " + info);
        return f;
    }

}
