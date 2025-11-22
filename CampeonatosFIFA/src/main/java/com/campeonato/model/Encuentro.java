package com.campeonato.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "\"Encuentro\"")
public class Encuentro {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "\"Id\"")
    private int id;
    
    @ManyToOne
    @JoinColumn(name = "\"IdCampeonato\"", referencedColumnName = "\"Id\"", nullable = false)
    private Campeonato campeonato;
    
    @ManyToOne
    @JoinColumn(name = "\"IdFase\"", referencedColumnName = "\"Id\"", nullable = false)
    private Fase fase;
    
    @ManyToOne
    @JoinColumn(name = "\"IdGrupo\"", referencedColumnName = "\"Id\"")
    private Grupo grupo;
    
    @ManyToOne
    @JoinColumn(name = "\"IdPaisLocal\"", referencedColumnName = "\"Id\"", nullable = false)
    private Pais paisLocal;
    
    @ManyToOne
    @JoinColumn(name = "\"IdPaisVisitante\"", referencedColumnName = "\"Id\"", nullable = false)
    private Pais paisVisitante;
    
    @Column(name = "\"GolesLocal\"")
    private Integer golesLocal;
    
    @Column(name = "\"GolesVisitante\"")
    private Integer golesVisitante;
    
    @Column(name = "\"FechaHora\"")
    private LocalDateTime fechaHora;
    
    @ManyToOne
    @JoinColumn(name = "\"IdEstadio\"", referencedColumnName = "\"Id\"")
    private Estadio estadio;

    public Encuentro() {
    }

    public Encuentro(int id, Campeonato campeonato, Fase fase, Grupo grupo, 
                     Pais paisLocal, Pais paisVisitante, Integer golesLocal, 
                     Integer golesVisitante, LocalDateTime fechaHora, Estadio estadio) {
        this.id = id;
        this.campeonato = campeonato;
        this.fase = fase;
        this.grupo = grupo;
        this.paisLocal = paisLocal;
        this.paisVisitante = paisVisitante;
        this.golesLocal = golesLocal;
        this.golesVisitante = golesVisitante;
        this.fechaHora = fechaHora;
        this.estadio = estadio;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Campeonato getCampeonato() {
        return campeonato;
    }

    public void setCampeonato(Campeonato campeonato) {
        this.campeonato = campeonato;
    }

    public Fase getFase() {
        return fase;
    }

    public void setFase(Fase fase) {
        this.fase = fase;
    }

    public Grupo getGrupo() {
        return grupo;
    }

    public void setGrupo(Grupo grupo) {
        this.grupo = grupo;
    }

    public Pais getPaisLocal() {
        return paisLocal;
    }

    public void setPaisLocal(Pais paisLocal) {
        this.paisLocal = paisLocal;
    }

    public Pais getPaisVisitante() {
        return paisVisitante;
    }

    public void setPaisVisitante(Pais paisVisitante) {
        this.paisVisitante = paisVisitante;
    }

    public Integer getGolesLocal() {
        return golesLocal;
    }

    public void setGolesLocal(Integer golesLocal) {
        this.golesLocal = golesLocal;
    }

    public Integer getGolesVisitante() {
        return golesVisitante;
    }

    public void setGolesVisitante(Integer golesVisitante) {
        this.golesVisitante = golesVisitante;
    }

    public LocalDateTime getFechaHora() {
        return fechaHora;
    }

    public void setFechaHora(LocalDateTime fechaHora) {
        this.fechaHora = fechaHora;
    }

    public Estadio getEstadio() {
        return estadio;
    }

    public void setEstadio(Estadio estadio) {
        this.estadio = estadio;
    }
}
