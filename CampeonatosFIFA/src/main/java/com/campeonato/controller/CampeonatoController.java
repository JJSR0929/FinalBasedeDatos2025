package com.campeonato.controller;

import com.campeonato.model.Campeonato;
import com.campeonato.repository.CampeonatoRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/campeonatos")
public class CampeonatoController {
    
    @Autowired
    private CampeonatoRepository repositorio;
    
    // ===== CRUD Completo =====
    
    @RequestMapping(value = "/listar", method = RequestMethod.GET)
    public List<Campeonato> listar() {
        return repositorio.findAll();
    }
    
    @RequestMapping(value = "/obtener/{id}", method = RequestMethod.GET)
    public ResponseEntity<Campeonato> obtener(@PathVariable int id) {
        Optional<Campeonato> campeonato = repositorio.findById(id);
        return campeonato.map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/crear", method = RequestMethod.POST)
    public Campeonato crear(@RequestBody Campeonato campeonato) {
        return repositorio.save(campeonato);
    }
    
    @RequestMapping(value = "/actualizar/{id}", method = RequestMethod.PUT)
    public ResponseEntity<Campeonato> actualizar(@PathVariable int id, @RequestBody Campeonato campeonatoActualizado) {
        Optional<Campeonato> campeonatoExistente = repositorio.findById(id);
        if (campeonatoExistente.isPresent()) {
            Campeonato campeonato = campeonatoExistente.get();
            campeonato.setNombre(campeonatoActualizado.getNombre());
            campeonato.setAño(campeonatoActualizado.getAño());
            campeonato.setPais(campeonatoActualizado.getPais());
            return ResponseEntity.ok(repositorio.save(campeonato));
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
}
