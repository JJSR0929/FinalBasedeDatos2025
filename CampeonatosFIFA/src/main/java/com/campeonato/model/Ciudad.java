package com.campeonato.model;

import jakarta.persistence.*;

@Entity
@Table(name = "\"Ciudad\"")
public class Ciudad {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "\"Id\"")
    private int id;
    
    @Column(name = "\"Ciudad\"", length = 100, nullable = false)
    private String nombre;
    
    @ManyToOne
    @JoinColumn(name = "\"IdPais\"", referencedColumnName = "\"Id\"", nullable = false)
    private Pais pais;

    public Ciudad() {
    }

    public Ciudad(int id, String nombre, Pais pais) {
        this.id = id;
        this.nombre = nombre;
        this.pais = pais;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public Pais getPais() {
        return pais;
    }

    public void setPais(Pais pais) {
        this.pais = pais;
    }
}
