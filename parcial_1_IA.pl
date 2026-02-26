

# Clases principales
es_un(agujero_negro, cuerpo_celeste)
es_un(galaxia, cuerpo_celeste)
es_un(cometa, cuerpo_celeste)
es_un(estrella, cuerpo_celeste)
es_un(planeta, cuerpo_celeste)
es_un(luna, cuerpo_celeste)

# Instancias
es_un(ton_618, agujero_negro)
es_un(via_lactea, galaxia)
es_un(halley, cometa)
es_un(alpha_centauri, estrella)
es_un(sol, estrella)
es_un(tierra, planeta)
es_un(titan, luna)

# Atributos edel nodo raiz
atributo(cuerpo_celeste, esta_en, el_cosmos)
atributo(cuerpo_celeste, gravedad, si)

# Atributos de clases
atributo(galaxia, contiene, millones_de_estrellas).
atributo(estrella, emite, luz_propia).
atributo(planeta, orbita, estrella).
atributo(planeta, tiene_vida, no).

# Atributos de isntancias
particular(via_lactea, contiene, miles_de_cuerpos_celestes)
particular(halley, formado_de, hielo_roca)
particular(sol, formado_de, fuego)
particular(alpha_centauri, esta_a, 4_22_anios_luz)
particular(tierra, tiene, vida)
particular(titan, contiene, metano)

# Reglas

# Popiedades directas
tiene_propiedad(Objeto, Atributo, Valor) :- 
    particular(Objeto, Atributo, Valor).

tiene_propiedad(Objeto, Atributo, Valor) :- 
    atributo(Objeto, Atributo, Valor),
    not(particular(Objeto, Atributo, _)).

tiene_propiedad(Objeto, Atributo, Valor) :-
    es_un(Objeto, Padre),
    tiene_propiedad(Padre, Atributo, Valor),
    not(particular(Objeto, Atributo, _)).

# Regla 4
es_tipo(X, Clase) :- es_un(X, Clase).
es_tipo(X, Clase) :- es_un(X, Y), es_tipo(Y, Clase).
