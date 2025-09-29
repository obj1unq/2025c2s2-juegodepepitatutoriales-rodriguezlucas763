import extras.*

object pepita {
	var energia = 500
	var property position = game.center()
   
    method fueAtrapada() {
	  return position == silvestre.position()
	}
	method image() {
	  if (self.fueAtrapada() || energia <= 0) {
		return "pepita-gris.png"
	  }
	  else return "pepita.png"
	}
	method comer(comida) {
		energia = energia + comida.energiaQueOtorga()
	}
	method volar(kms) {
		energia = energia - 10 - kms*9 
	}
	method energia() {
		return energia
	}

	method moverIzquierda() {
    	position = position.left(1)
		self.volar(1)
	}
	method moverDerecha() {
		position = position.right(1)
		self.volar(1)
	}
	method moverArriba() {
    	position = position.up(1)
		self.volar(1)
	}
	method moverAbajo() {
		position = position.down(1)
		self.volar(1)
	}

}

