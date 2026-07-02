// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

/**
 * @title TraceKu — Supply Chain Tracker
 * @notice Track produk dari petani → distributor → toko → konsumen
 * @dev Data tersimpan immutable di blockchain
 */
contract TraceKu {

    // ==================== DATA STRUCTURES ====================

    enum Status {
        Created,        // Produk baru ditambahkan
        InTransit,      // Sedang dikirim
        Delivered,      // Sampai di tujuan
        Received,       // Diterima oleh penerima
        Verified        // Sudah diverifikasi konsumen
    }

    struct History {
        Status status;
        address actor;        // Siapa yang update
        string location;      // Lokasi update
        string notes;         // Catatan tambahan
        uint256 timestamp;    // Kapan diupdate
    }

    struct Product {
        uint256 id;
        string name;           // Nama produk
        string origin;         // Asal produk
        string description;    // Deskripsi
        string ipfsHash;       // Hash untuk foto/dokumen di IPFS
        address producer;      // Petani/produsen (pembuat)
        uint256 createdAt;     // Kapan dibuat
        Status currentStatus;  // Status saat ini
        bool exists;           // Apakah produk ada
    }

    // ==================== STATE VARIABLES ====================

    uint256 public productCount;
    mapping(uint256 => Product) public products;
    mapping(uint256 => History[]) public productHistory;

    // ==================== EVENTS ====================

    event ProductCreated(
        uint256 indexed productId,
        string name,
        string origin,
        address indexed producer,
        uint256 timestamp
    );

    event StatusUpdated(
        uint256 indexed productId,
        Status status,
        address indexed actor,
        string location,
        uint256 timestamp
    );

    // ==================== FUNCTIONS ====================

    /**
     * @notice Tambah produk baru (hanya producer/produsen)
     * @param _name Nama produk
     * @param _origin Asal produk (misal: "Desa Sumberagung, Malang")
     * @param _description Deskripsi produk
     * @param _ipfsHash Hash IPFS untuk foto/dokumen
     */
    function createProduct(
        string memory _name,
        string memory _origin,
        string memory _description,
        string memory _ipfsHash
    ) external returns (uint256) {
        productCount++;
        uint256 productId = productCount;

        products[productId] = Product({
            id: productId,
            name: _name,
            origin: _origin,
            description: _description,
            ipfsHash: _ipfsHash,
            producer: msg.sender,
            createdAt: block.timestamp,
            currentStatus: Status.Created,
            exists: true
        });

        // Tambah history awal
        productHistory[productId].push(History({
            status: Status.Created,
            actor: msg.sender,
            location: _origin,
            notes: "Produk ditambahkan oleh produsen",
            timestamp: block.timestamp
        }));

        emit ProductCreated(productId, _name, _origin, msg.sender, block.timestamp);
        return productId;
    }

    /**
     * @notice Update status produk
     * @param _productId ID produk
     * @param _status Status baru
     * @param _location Lokasi update
     * @param _notes Catatan
     */
    function updateStatus(
        uint256 _productId,
        Status _status,
        string memory _location,
        string memory _notes
    ) external {
        require(products[_productId].exists, "Produk tidak ada");

        // Update status
        products[_productId].currentStatus = _status;

        // Tambah ke history
        productHistory[_productId].push(History({
            status: _status,
            actor: msg.sender,
            location: _location,
            notes: _notes,
            timestamp: block.timestamp
        }));

        emit StatusUpdated(_productId, _status, msg.sender, _location, block.timestamp);
    }

    /**
     * @notice Ambil info produk
     * @param _productId ID produk
     */
    function getProduct(uint256 _productId) external view returns (
        uint256 id,
        string memory name,
        string memory origin,
        string memory description,
        string memory ipfsHash,
        address producer,
        uint256 createdAt,
        Status currentStatus
    ) {
        Product memory p = products[_productId];
        require(p.exists, "Produk tidak ada");
        return (p.id, p.name, p.origin, p.description, p.ipfsHash, p.producer, p.createdAt, p.currentStatus);
    }

    /**
     * @notice Ambil semua history produk
     * @param _productId ID produk
     */
    function getProductHistory(uint256 _productId) external view returns (History[] memory) {
        require(products[_productId].exists, "Produk tidak ada");
        return productHistory[_productId];
    }

    /**
     * @notice Ambil jumlah total produk
     */
    function getProductCount() external view returns (uint256) {
        return productCount;
    }
}
