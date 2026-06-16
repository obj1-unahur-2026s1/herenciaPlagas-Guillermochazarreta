class Plagas {
    var poblacion

    method transmiteEnfermedades(){
        return poblacion >= 10 && self.condicionAdicional()
    }
    method condicionAdicional()
    method nivelDeDanio() //metodo abstracto para que no se inicialice
    method atacar(unElemento){
        unElemento.recibirAtaqueDe(self)
        self.efectosDeAtaque()
    }
    method efectosDeAtaque() {
      poblacion = poblacion * 1.1
    }
}

class Cucarachas inherits Plagas{
    var peso
    override  method nivelDeDanio(){
        return poblacion * 0.5
    }
    override method condicionAdicional(){
        return peso >= 10
    }
    override method atacar(unElemento){
        super(unElemento)
        peso = peso + 2
    }
}

class Pulgas inherits Plagas{
    override method nivelDeDanio() {
        return poblacion * 2
    }
    override method condicionAdicional(){ return true}
}

class Garrapatas inherits Pulgas{
    override method efectosDeAtaque() {
        poblacion = poblacion * 1.2
    }
}

class Mosquitos inherits Plagas{
    override method nivelDeDanio() {
        return poblacion
    }
    override method condicionAdicional(){
        return poblacion % 3 == 0
    }
}
