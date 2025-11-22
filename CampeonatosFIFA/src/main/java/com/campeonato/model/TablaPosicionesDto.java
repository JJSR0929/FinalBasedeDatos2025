package com.campeonato.model;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;

@Entity
public class TablaPosicionesDto {
    
    @Id
    private int id;
    
    private String pais;
    private int pj;  // Partidos jugados
    private int pg;  // Partidos ganados
    private int pe;  // Partidos empatados
    private int pp;  // Partidos perdidos
    private int gf;  // Goles a favor
    private int gc;  // Goles en contra
    private int puntos;

    public TablaPosicionesDto() {
    }

    public TablaPosicionesDto(int id, String pais, int pj, int pg, int pe, int pp, int gf, int gc, int puntos) {
        this.id = id;
        this.pais = pais;
        this.pj = pj;
        this.pg = pg;
        this.pe = pe;
        this.pp = pp;
        this.gf = gf;
        this.gc = gc;
        this.puntos = puntos;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getPais() {
        return pais;
    }

    public void setPais(String pais) {
        this.pais = pais;
    }

    public int getPj() {
        return pj;
    }

    public void setPj(int pj) {
        this.pj = pj;
    }

    public int getPg() {
        return pg;
    }

    public void setPg(int pg) {
        this.pg = pg;
    }

    public int getPe() {
        return pe;
    }

    public void setPe(int pe) {
        this.pe = pe;
    }

    public int getPp() {
        return pp;
    }

    public void setPp(int pp) {
        this.pp = pp;
    }

    public int getGf() {
        return gf;
    }

    public void setGf(int gf) {
        this.gf = gf;
    }

    public int getGc() {
        return gc;
    }

    public void setGc(int gc) {
        this.gc = gc;
    }

    public int getPuntos() {
        return puntos;
    }

    public void setPuntos(int puntos) {
        this.puntos = puntos;
    }
}
