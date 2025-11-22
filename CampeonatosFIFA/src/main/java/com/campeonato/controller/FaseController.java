package com.campeonato.controller;

import com.campeonato.model.Fase;
import com.campeonato.repository.FaseRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/fases")
public class FaseController {
    
    @Autowired
    private FaseRepository repositorio;
    
    // ===== CRUD Completo =====
    
    @RequestMapping(value = "/listar", method = RequestMethod.GET)
    public List<Fase> listar() {
        return repositorio.findAll();
    }
    
    @RequestMapping(value = "/obtener/{id}", method = RequestMethod.GET)
    public ResponseEntity<Fase> obtener(@PathVariable int id) {
        Optional<Fase> fase = repositorio.findById(id);
        return fase.map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/crear", method = RequestMethod.POST)
    public Fase crear(@RequestBody Fase fase) {
        return repositorio.save(fase);
    }
    
    @RequestMapping(value = "/actualizar/{id}", method = RequestMethod.PUT)
    public ResponseEntity<Fase> actualizar(@PathVariable int id, @RequestBody Fase faseActualizada) {
        Optional<Fase> faseExistente = repositorio.findById(id);
        if (faseExistente.isPresent()) {
            Fase fase = faseExistente.get();
            fase.setNombre(faseActualizada.getNombre());
            fase.setOrden(faseActualizada.getOrden());
            return ResponseEntity.ok(repositorio.save(fase));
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
    
    @RequestMapping(value = "/listarordenadas", method = RequestMethod.GET)
    public List<Fase> listarOrdenadas() {
        return repositorio.listarOrdenadas();
    }
}
