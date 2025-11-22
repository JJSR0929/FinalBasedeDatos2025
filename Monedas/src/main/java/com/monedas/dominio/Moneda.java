package com.monedas.dominio;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "Moneda")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Moneda {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Id")
    private Integer id;
    
    @Column(name = "Moneda", length = 100)
    private String moneda;
    
    @Column(name = "Sigla", length = 5)
    private String sigla;
    
    @Column(name = "Simbolo", length = 5)
    private String simbolo;
    
    @Column(name = "Emisor", length = 100)
    private String emisor;
    
    @Lob
    @Column(name = "Imagen")
    private byte[] imagen;
}
