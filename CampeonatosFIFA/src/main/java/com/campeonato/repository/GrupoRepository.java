package com.campeonato.repository;

import com.campeonato.model.Grupo;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface GrupoRepository extends JpaRepository<Grupo, Integer> {
    
    @Query("SELECT g FROM Grupo g " +
           "JOIN Campeonato c ON g.campeonato=c " +
           "WHERE c.id=?1 " +
           "ORDER BY g.nombre ASC")
    List<Grupo> listarCampeonato(int id);
    
    @Query(value = "SELECT * FROM fobtenertablaposiciones(:idgrupotabla) ORDER BY \"Puntos\" DESC, \"GF\" - \"GC\" DESC", 
           nativeQuery = true)
    List<Object[]> obtenerTablaPosiciones(int idgrupotabla);
}
