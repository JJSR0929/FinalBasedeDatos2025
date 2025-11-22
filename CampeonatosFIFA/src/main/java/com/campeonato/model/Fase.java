package com.campeonato.model;

import jakarta.persistence.*;

@Entity
@Table(name = "\"Fase\"")
public class Fase {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "\"Id\"")
    private int id;
    
    @Column(name = "\"Fase\"", length = 50, nullable = false)
    private String nombre;
    
    @Column(name = "\"Orden\"")
    private Integer orden;

    public Fase() {
    }

    public Fase(int id, String nombre, Integer orden) {
        this.id = id;
        this.nombre = nombre;
        this.orden = orden;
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

    public Integer getOrden() {
        return orden;
    }

    public void setOrden(Integer orden) {
        this.orden = orden;
    }
}
