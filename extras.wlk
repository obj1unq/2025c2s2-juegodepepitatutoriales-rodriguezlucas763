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
