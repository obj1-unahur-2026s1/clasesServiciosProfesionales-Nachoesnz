class Profesional{
    var property universidad
    method honorariosProfesional()
    method provinciasDondePuedeEjercer()
}

class Universidad{
    var property provinciaDondeReside
    var property honorariosPorHora
}

class ProfesionalUniversitario inherits Profesional{
    override method honorariosProfesional(){
        return self.universidad().honorariosPorHora()
    }
    override method provinciasDondePuedeEjercer(){
        return #{self.universidad().provinciaDondeReside()}
    }
}

class ProfesionalLitoral inherits Profesional{
    override method honorariosProfesional(){
        return 3000
    }
    override method provinciasDondePuedeEjercer(){
        return #{"Entre Rios","Santa Fe","Corrientes"}
    }

}

class ProfesionalLibre inherits Profesional{
    var property sueldoLibre
    const property provincias = #{}

    override method honorariosProfesional(){
        return sueldoLibre
    }
    override method provinciasDondePuedeEjercer(){
        return provincias
    }

}


class EmpresaDeServicios{

    var property honorariosDeReferencia

    const profesionalesDeLaEmpresa = #{}

    method contratarEmpleado(profesionalNuevo){
        profesionalesDeLaEmpresa.add(profesionalNuevo)
    }

    method expulsarEmpleado(profesionalExpulsado){
        profesionalesDeLaEmpresa.remove(profesionalExpulsado)
    }

    method cantidadProfesionalesDeDeterminadaUniversidad(unaUniversidad){
        return profesionalesDeLaEmpresa.count({profesional => profesional.universidad() == unaUniversidad})
    }

    method profesionalesCaros(){
        return profesionalesDeLaEmpresa.filter({profesional => profesional.honorariosProfesional() > self.honorariosDeReferencia()})
    }

    method universidadesDeProfesionalesContratados(){
        return profesionalesDeLaEmpresa.map({ profesional => profesional.universidad() }).asSet()
    }

    method profesionalMasBarato(){
        if (profesionalesDeLaEmpresa.isEmpty()) {
            self.error("No se puede calcular el profesional más barato porque la empresa no tiene contratados")
        }
        return profesionalesDeLaEmpresa.min({ profesional => profesional.honorariosProfesional() })
    }

    method esDeGenteAcotada() {
        return profesionalesDeLaEmpresa.all({ profesional => 
            profesional.provinciasDondePuedeEjercer().size() <= 3 
        })
    }
}