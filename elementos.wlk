import plagas.*
class Hogar{
  var mugre
  const confort

  method esBuena(){
    return mugre * 2  <= confort
  }
  method recibirAtaqueDe(unaPlaga){
    mugre = mugre + unaPlaga.nivelDeDanio()
  }
}

class Huerta{
  var capDeProduccion
  method esBuena(){
    return capDeProduccion  > nivelDeCosecha.valor()
  }

  method recibirAtaqueDe(unaPlaga){
    capDeProduccion = capDeProduccion - (unaPlaga.nivelDeDanio() * 0.1) + self.ataqueAdicionalDe(unaPlaga)
  }

  method ataqueAdicionalDe(unaPlaga){
    if(unaPlaga.transmiteEnfermedades()){
      return 10
    }else{
      return 0
    }
  }
}
object nivelDeCosecha {
  var property valor = 10
}
class Mascota {
  var salud 
  method esBuena(){
    return salud > 250
  }
  method recibirAtaqueDe(unaPlaga){
    if(unaPlaga.transmiteEnfermedades()){
      salud = salud - unaPlaga.nivelDeDanio()
    }
  }
}

class Barrios {
  const elementos = []

  method esBuenoUnElemento(unElemnto){
    return unElemnto.esBuena()
  }
  method esBarrioCopado(){
    return elementos.count({e => self.esBuenoUnElemento(e)})>
           elementos.count({e => !self.esBuenoUnElemento(e)})
  }
}