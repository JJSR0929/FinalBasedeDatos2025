package com.campeonato.controller;

import com.campeonato.model.GrupoPais;
import com.campeonato.model.GrupoPaisId;
import com.campeonato.repository.GrupoPaisRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/grupopais")
public class GrupoPaisController {
    
    @Autowired
    private GrupoPaisRepository repositorio;
    
    // ===== CRUD Completo =====
    
    @RequestMapping(value = "/listar", method = RequestMethod.GET)
    public List<GrupoPais> listar() {
        return repositorio.findAll();
    }
    
    @RequestMapping(value = "/obtener", method = RequestMethod.POST)
    public ResponseEntity<GrupoPais> obtener(@RequestBody GrupoPaisId id) {
        Optional<GrupoPais> grupoPais = repositorio.findById(id);
        return grupoPais.map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/crear", method = RequestMethod.POST)
    public GrupoPais crear(@RequestBody GrupoPais grupoPais) {
        return repositorio.save(grupoPais);
    }
    
    @RequestMapping(value = "/eliminar", method = RequestMethod.DELETE)
    public ResponseEntity<Void> eliminar(@RequestBody GrupoPaisId id) {
        if (repositorio.existsById(id)) {
            repositorio.deleteById(id);
            return ResponseEntity.ok().build();
        }
        return ResponseEntity.notFound().build();
    }
}
