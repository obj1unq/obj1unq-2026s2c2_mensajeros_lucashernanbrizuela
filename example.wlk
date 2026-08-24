object paquete {

	var estaPagado = false

	method precioPaquete(destino){
		return destino.precio()
	}

	method marcarQueEstaPago() {
	   estaPagado = true
	}
	 
	method  sipuedeSerEntregadoPor_EnUnDeterminadoDestino_(mensajero,destino){
	  if (estaPagado){
      return destino.puedePasar(mensajero)
	  }else{
      return false
	  }
	}

  method estaPagado() = estaPagado 
	
}

object puenteDeBrooklyn {
  method precio() {
    return 150
  }
  method puedePasar(mensajero) {
    return mensajero.peso() <= 1000
  }
}

object laMatrix {
  method precio() {
    return 500
  }

  method puedePasar(mensajero) {
    return mensajero.puedeLlamar()
  }
}

object jeanGrey {

  method peso() = 65 

  method puedeLlamar() {
	return true
  }

}

object neo {

  var credito = 0

  method peso() = 0

  method puedeLlamar() {
	return credito > 0
  }

  method actualizarCredito(cantidad) {
	 credito += cantidad
  }

}

object saraConnor {

  var pesoActual = 0
  var vehiculoActual = moto

  method peso(){
	return pesoActual + vehiculoActual.peso()
  }

  method actualizarPeso(pesoNuevo) {
	pesoActual = pesoNuevo
  }

  method actualizarVehiculo(vehiculo) {
	vehiculoActual = vehiculo
  }


  method puedeLlamar() {
	return false
  }

}

object moto {

	method peso() =  100
  
}

object camion {

	var acoplados = 0

	method peso() {
		return 500 + (500 * acoplados)
	}

  method agregarACoplados() {
    acoplados += 1
  }
  
}


/*

### Para pensar:
1) definir Tipo de los objetos polimórficos
Los tipos de los objeto polimorficoson:
Mensajero
Destino
Vehiculo

2) mensajes de los tipos de los obejtos polimorficos
Los mensajes que entienden los tipos son
Para Mensajero:
  peso()  actualizarPeso(pesoNuevo)  puedeLlamar()
para Destino:
  precio() puedePasar(mensajero)
para Vehiculo:
  peso() =

3) quienes usan los mensajes polimórficos
Los objetos que usan los mensjess polimorficos son
paquete
puenteDeBrooklyn
LaMatrix
saraConnor

4) 

5) Mencionar un mensaje que sea una orden y otro que sea una consulta
Un mensaje que sea una orden seria:
  marcarQueEstaPago() (Del objeto Paquete)
Un mensaje que sea una consulta seria:
  puedeLlamar() (Del Objeto Jean Gray)

6) En tu solución, 
el mensajero es un atributo del paquete o no? Por qué? Pensar como sería la manera alternativa.

No, el mensajero no es un atributo.
Porque considere que es mejor que cuando se utiliza el mensaje,
sipuedeSerEntregadoPor_EnUnDeterminadoDestino_(parametro, destino),
 me pasen directamente ahi al mensajero para yo poder
preguntar si a un destino puede ir ese mensajero dado por parametro.

7) 


*/

