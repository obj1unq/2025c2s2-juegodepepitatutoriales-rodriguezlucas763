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
	method validarMover(direccion) {
	  if (energia <= 0) {
		self.error("No tengo energia")
	  }
	}
	method mover(direccion){
		self.validarMover(direccion)
		position = direccion.nuevaPosicion(self)
		self.volar(1)
	}

}

