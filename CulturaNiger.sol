// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title CulturaNiger
 * @dev Registro de ingenieria de carnes secas y proteccion lipidica.
 * Serie: Sabores de Africa (21/54)
 */
contract CulturaNiger {

    struct Plato {
        string nombre;
        string ingredientes;
        string preparacion;
        uint256 espesorCorteMM;     // Espesor de la carne en milimetros (1-5)
        uint256 densidadLabu;       // Cobertura de pasta de cacahuete (1-10)
        bool requiereSecadoSolar;   // Validador de proceso UV
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public registroCulinario;
    uint256 public totalRegistros;
    address public owner;

    constructor() {
        owner = msg.sender;
        // Inauguramos con el Kilishi (Ingenieria de la preservacion)
        registrarPlato(
            "Kilishi", 
            "Carne de res o camello, pasta de cacahuete (Labu), especias, jengibre.",
            "Corte ultra-fino de la carne, secado al sol, banado en pasta de cacahuete y asado breve al fuego.",
            2, 
            9, 
            true
        );
    }

    function registrarPlato(
        string memory _nombre, 
        string memory _ingredientes,
        string memory _preparacion,
        uint256 _espesor, 
        uint256 _densidad,
        bool _secado
    ) public {
        require(bytes(_nombre).length > 0, "Nombre requerido");
        require(_espesor > 0 && _espesor <= 10, "Espesor fuera de rango tecnico");

        totalRegistros++;
        registroCulinario[totalRegistros] = Plato({
            nombre: _nombre,
            ingredientes: _ingredientes,
            preparacion: _preparacion,
            espesorCorteMM: _espesor,
            densidadLabu: _densidad,
            requiereSecadoSolar: _secado,
            likes: 0,
            dislikes: 0
        });
    }

    function darLike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].likes++;
    }

    function consultarPlato(uint256 _id) public view returns (
        string memory nombre,
        uint256 espesor,
        uint256 densidad,
        bool secado,
        uint256 likes
    ) {
        require(_id > 0 && _id <= totalRegistros, "ID inexistente");
        Plato storage p = registroCulinario[_id];
        return (p.nombre, p.espesorCorteMM, p.densidadLabu, p.requiereSecadoSolar, p.likes);
    }
}
