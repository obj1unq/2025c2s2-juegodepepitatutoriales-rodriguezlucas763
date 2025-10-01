import pepita.*
object silvestre {
  const presa = pepita
  
  method position() {
    return game.at(3.max(presa.position().x()), 0)
  }
  method image() {
    return "silvestre.png"
  }
}

object arriba {
  method nuevaPosicion(personaje) {
    const posicionAnterior = personaje.position()

    if(game.height() - 1 == personaje.position().y()){
      return posicionAnterior
    }
    else return personaje.position().up(1)
  }
}
object abajo {
  method nuevaPosicion(personaje) {
    const posicionAnterior = personaje.position()

    if(personaje.position().y() == 0){
      return posicionAnterior
    }
    else return personaje.position().down(1)
  }
}
object izquierda {
  method nuevaPosicion(personaje) {
    const posicionAnterior = personaje.position()

    if(personaje.position().x() == 0){
      return posicionAnterior
    }
    else return personaje.position().left(1)
  }
}
object derecha {
  method nuevaPosicion(personaje) {
    const posicionAnterior = personaje.position()

    if(game.width() - 1 == personaje.position().x()){
      return posicionAnterior
    }
    else return personaje.position().right(1)
  }
}