package com.campeonato.controller;

import com.campeonato.model.Grupo;
import com.campeonato.model.TablaPosicionesDto;
import com.campeonato.repository.GrupoRepository;
import jakarta.persistence.EntityManager;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/grupos")
public class GrupoController {
    
    @Autowired
    private GrupoRepository repositorio;
    
    @Autowired
    private EntityManager em;
    
    // ===== CRUD Básico =====
    
    @RequestMapping(value = "/listar", method = RequestMethod.GET)
    public List<Grupo> listar() {
        return repositorio.findAll();
    }
    
    @RequestMapping(value = "/obtener/{id}", method = RequestMethod.GET)
    public ResponseEntity<Grupo> obtener(@PathVariable int id) {
        Optional<Grupo> grupo = repositorio.findById(id);
        return grupo.map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/crear", method = RequestMethod.POST)
    public Grupo crear(@RequestBody Grupo grupo) {
        return repositorio.save(grupo);
    }
    
    @RequestMapping(value = "/actualizar/{id}", method = RequestMethod.PUT)
    public ResponseEntity<Grupo> actualizar(@PathVariable int id, @RequestBody Grupo grupoActualizado) {
        Optional<Grupo> grupoExistente = repositorio.findById(id);
        if (grupoExistente.isPresent()) {
            Grupo grupo = grupoExistente.get();
            grupo.setNombre(grupoActualizado.getNombre());
            grupo.setCampeonato(grupoActualizado.getCampeonato());
            return ResponseEntity.ok(repositorio.save(grupo));
        }
        return ResponseEntity.notFound().build();
    }
    
    @RequestMapping(value = "/eliminar/{id}", method = RequestMethod.DELETE)
    public ResponseEntity<Void> eliminar(@PathVariable int id) {
        if (repositorio.existsById(id)) {
            repositorio.deleteById(id);
            return ResponseEntity.ok().build();
        }
        return ResponseEntity.notFound().build();
    }
    
    // ===== Métodos Especiales =====
    
    @RequestMapping(value = "/listarcampeonato/{idCampeonato}", method = RequestMethod.GET)
    public List<Grupo> listarCampeonato(@PathVariable int idCampeonato) {
        return repositorio.listarCampeonato(idCampeonato);
    }
    
    // ***** Tabla de Posiciones *****
    @RequestMapping(value = "/posiciones/{idGrupo}", method = RequestMethod.GET)
    public List<TablaPosicionesDto> listarTablaPosiciones(@PathVariable int idGrupo) {
        @SuppressWarnings("unchecked")
        List<TablaPosicionesDto> tablaPosiciones = em
                .createNativeQuery(
                        "SELECT * FROM fobtenertablaposiciones(:idgrupotabla) ORDER BY \"Puntos\" DESC, \"GF\" - \"GC\" DESC",
                        TablaPosicionesDto.class)
                .setParameter("idgrupotabla", idGrupo)
                .getResultList();
        return tablaPosiciones;
    }
}
