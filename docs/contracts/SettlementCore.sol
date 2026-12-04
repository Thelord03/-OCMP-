// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title SettlementCore
 * @dev Núcleo de liquidación y registro verificable para migración de sistemas legacy.
 */
contract SettlementCore {
    address public admin;
    bool public paused;

    struct MigrationRecord {
        bytes32 dataHash;
        uint256 amount;
        uint256 timestamp;
        address beneficiary;
        bool settled;
    }

    // Mapeo de ID de transacción del sistema tradicional hacia su registro on-chain
    mapping(bytes32 => MigrationRecord) public records;
    mapping(address => bool) public authorizedOperators;

    event OperatorUpdated(address indexed operator, bool status);
    event RecordMigrated(bytes32 indexed legacyTxId, address indexed beneficiary, uint256 amount, bytes32 dataHash);
    event EmergencyPause(bool status);

    modifier onlyAdmin() {
        require(msg.sender == admin, "No autorizado: solo admin");
        _;
    }

    modifier onlyOperator() {
        require(authorizedOperators[msg.sender] || msg.sender == admin, "No autorizado: operador invalido");
        _;
    }

    modifier whenNotPaused() {
        require(!paused, "Sistema pausado temporalmente");
        _;
    }

    constructor() {
        admin = msg.sender;
        authorizedOperators[msg.sender] = true;
    }

    function setOperator(address _operator, bool _status) external onlyAdmin {
        authorizedOperators[_operator] = _status;
        emit OperatorUpdated(_operator, _status);
    }

    function setPaused(bool _status) external onlyAdmin {
        paused = _status;
        emit EmergencyPause(_status);
    }

    /**
     * @dev Migra y liquida un registro proveniente del sistema tradicional.
     * @param _legacyTxId Identificador unico del sistema origen.
     * @param _beneficiary Billetera destino del activo o comprobante.
     * @param _amount Valor asociado a la operacion.
     * @param _dataHash Hash criptografico de los metadatos off-chain.
     */
    function migrateAndSettle(
        bytes32 _legacyTxId,
        address _beneficiary,
        uint256 _amount,
        bytes32 _dataHash
    ) external onlyOperator whenNotPaused {
        require(!records[_legacyTxId].settled, "Operacion ya migrada previamente");
        require(_beneficiary != address(0), "Direccion de beneficiario invalida");

        records[_legacyTxId] = MigrationRecord({
            dataHash: _dataHash,
            amount: _amount,
            timestamp: block.timestamp,
            beneficiary: _beneficiary,
            settled: true
        });

        emit RecordMigrated(_legacyTxId, _beneficiary, _amount, _dataHash);
    }

    /**
     * @dev Verifica si una transaccion del sistema anterior ya fue consolidada.
     */
    function verifyMigration(bytes32 _legacyTxId) external view returns (bool, uint256, address) {
        MigrationRecord memory rec = records[_legacyTxId];
        return (rec.settled, rec.timestamp, rec.beneficiary);
    }
}
