package com.campeonato.controller;

import com.campeonato.model.Pais;
import com.campeonato.repository.PaisRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/paises")
public class PaisController {
    
    @Autowired
    private PaisRepository repositorio;
    
    // ===== CRUD Completo =====
    
    @RequestMapping(value = "/listar", method = RequestMethod.GET)
    public List<Pais> listar() {
        return repositorio.findAll();
    }
    
    @RequestMapping(value = "/obtener/{id}", method = RequestMethod.GET)
    public ResponseEntity<Pais> obtener(@PathVariable int id) {
        Optional<Pais> pais = repositorio.findById(id);
        return pais.map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/crear", method = RequestMethod.POST)
    public Pais crear(@RequestBody Pais pais) {
        return repositorio.save(pais);
    }
    
    @RequestMapping(value = "/actualizar/{id}", method = RequestMethod.PUT)
    public ResponseEntity<Pais> actualizar(@PathVariable int id, @RequestBody Pais paisActualizado) {
        Optional<Pais> paisExistente = repositorio.findById(id);
        if (paisExistente.isPresent()) {
            Pais pais = paisExistente.get();
            pais.setNombre(paisActualizado.getNombre());
            pais.setEntidad(paisActualizado.getEntidad());
            return ResponseEntity.ok(repositorio.save(pais));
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
