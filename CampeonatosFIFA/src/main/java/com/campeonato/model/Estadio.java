package com.campeonato.model;

import jakarta.persistence.*;

@Entity
@Table(name = "\"Estadio\"")
public class Estadio {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "\"Id\"")
    private int id;
    
    @Column(name = "\"Estadio\"", length = 100, nullable = false)
    private String nombre;
    
    @Column(name = "\"Capacidad\"")
    private Integer capacidad;
    
    @ManyToOne
    @JoinColumn(name = "\"IdCiudad\"", referencedColumnName = "\"Id\"", nullable = false)
    private Ciudad ciudad;

    public Estadio() {
    }

    public Estadio(int id, String nombre, Integer capacidad, Ciudad ciudad) {
        this.id = id;
        this.nombre = nombre;
        this.capacidad = capacidad;
        this.ciudad = ciudad;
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

    public Integer getCapacidad() {
        return capacidad;
    }

    public void setCapacidad(Integer capacidad) {
        this.capacidad = capacidad;
    }

    public Ciudad getCiudad() {
        return ciudad;
    }

    public void setCiudad(Ciudad ciudad) {
        this.ciudad = ciudad;
    }
}
