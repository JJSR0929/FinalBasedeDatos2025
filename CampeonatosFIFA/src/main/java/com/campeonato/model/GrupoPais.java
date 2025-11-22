package com.campeonato.model;

import jakarta.persistence.*;

@Entity
@IdClass(GrupoPaisId.class)
@Table(name = "\"GrupoPais\"")
public class GrupoPais {
    
    @Id
    @ManyToOne
    @JoinColumn(name = "\"IdGrupo\"", referencedColumnName = "\"Id\"", nullable = false)
    private Grupo grupo;
    
    @Id
    @ManyToOne
    @JoinColumn(name = "\"IdPais\"", referencedColumnName = "\"Id\"", nullable = false)
    private Pais pais;

    public GrupoPais() {
    }

    public GrupoPais(Grupo grupo, Pais pais) {
        this.grupo = grupo;
        this.pais = pais;
    }

    public Grupo getGrupo() {
        return grupo;
    }

    public void setGrupo(Grupo grupo) {
        this.grupo = grupo;
    }

    public Pais getPais() {
        return pais;
    }

    public void setPais(Pais pais) {
        this.pais = pais;
    }
}
