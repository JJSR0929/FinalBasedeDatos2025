package com.campeonato.model;

import jakarta.persistence.*;

@Entity
@Table(name = "\"Pais\"")
public class Pais {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "\"Id\"")
    private int id;
    
    @Column(name = "\"Pais\"", length = 100, unique = true)
    private String nombre;
    
    @Column(name = "\"Entidad\"")
    private String entidad;

    public Pais() {
    }

    public Pais(int id, String nombre, String entidad) {
        this.id = id;
        this.nombre = nombre;
        this.entidad = entidad;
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

    public String getEntidad() {
        return entidad;
    }

    public void setEntidad(String entidad) {
        this.entidad = entidad;
    }
}
