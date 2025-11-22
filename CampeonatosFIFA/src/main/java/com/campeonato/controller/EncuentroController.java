package com.campeonato.controller;

import com.campeonato.model.Encuentro;
import com.campeonato.repository.EncuentroRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/encuentros")
public class EncuentroController {
    
    @Autowired
    private EncuentroRepository repositorio;
    
    // ===== CRUD Completo =====
    
    @RequestMapping(value = "/listar", method = RequestMethod.GET)
    public List<Encuentro> listar() {
        return repositorio.findAll();
    }
    
    @RequestMapping(value = "/obtener/{id}", method = RequestMethod.GET)
    public ResponseEntity<Encuentro> obtener(@PathVariable int id) {
        Optional<Encuentro> encuentro = repositorio.findById(id);
        return encuentro.map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/crear", method = RequestMethod.POST)
    public Encuentro crear(@RequestBody Encuentro encuentro) {
        return repositorio.save(encuentro);
    }
    
    @RequestMapping(value = "/actualizar/{id}", method = RequestMethod.PUT)
    public ResponseEntity<Encuentro> actualizar(@PathVariable int id, @RequestBody Encuentro encuentroActualizado) {
        Optional<Encuentro> encuentroExistente = repositorio.findById(id);
        if (encuentroExistente.isPresent()) {
            Encuentro encuentro = encuentroExistente.get();
            encuentro.setCampeonato(encuentroActualizado.getCampeonato());
            encuentro.setFase(encuentroActualizado.getFase());
            encuentro.setGrupo(encuentroActualizado.getGrupo());
            encuentro.setPaisLocal(encuentroActualizado.getPaisLocal());
            encuentro.setPaisVisitante(encuentroActualizado.getPaisVisitante());
            encuentro.setGolesLocal(encuentroActualizado.getGolesLocal());
            encuentro.setGolesVisitante(encuentroActualizado.getGolesVisitante());
            encuentro.setFechaHora(encuentroActualizado.getFechaHora());
            encuentro.setEstadio(encuentroActualizado.getEstadio());
            return ResponseEntity.ok(repositorio.save(encuentro));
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
    public List<Encuentro> listarPorCampeonato(@PathVariable int idCampeonato) {
        return repositorio.listarPorCampeonato(idCampeonato);
    }
    
    @RequestMapping(value = "/listargrupo/{idGrupo}", method = RequestMethod.GET)
    public List<Encuentro> listarPorGrupo(@PathVariable int idGrupo) {
        return repositorio.listarPorGrupo(idGrupo);
    }
    
    @RequestMapping(value = "/listarfase/{idFase}", method = RequestMethod.GET)
    public List<Encuentro> listarPorFase(@PathVariable int idFase) {
        return repositorio.listarPorFase(idFase);
    }
    
    @RequestMapping(value = "/listarpais/{idPais}", method = RequestMethod.GET)
    public List<Encuentro> listarPorPais(@PathVariable int idPais) {
        return repositorio.listarPorPais(idPais);
    }
}
