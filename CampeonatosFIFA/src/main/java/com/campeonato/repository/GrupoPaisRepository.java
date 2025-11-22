package com.campeonato.repository;

import com.campeonato.model.GrupoPais;
import com.campeonato.model.GrupoPaisId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface GrupoPaisRepository extends JpaRepository<GrupoPais, GrupoPaisId> {
}
