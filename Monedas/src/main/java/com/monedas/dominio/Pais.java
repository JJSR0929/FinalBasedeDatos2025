package com.monedas.dominio;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "Pais")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Pais {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Id")
    private Integer id;
    
    @Column(name = "Pais", length = 50)
    private String pais;
    
    @Column(name = "CodigoAlfa2", length = 5)
    private String codigoAlfa2;
    
    @Column(name = "CodigoAlfa3", length = 5)
    private String codigoAlfa3;
    
    @Column(name = "IdMoneda")
    private Integer idMoneda;
    
    @Lob
    @Column(name = "Mapa")
    private byte[] mapa;
    
    @Lob
    @Column(name = "Bandera")
    private byte[] bandera;
    
    @ManyToOne
    @JoinColumn(name = "IdMoneda", referencedColumnName = "Id", insertable = false, updatable = false)
    private Moneda moneda;
}
