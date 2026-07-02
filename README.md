# 📦 TraceKu — Supply Chain Tracker

> Blockchain-based supply chain tracking untuk UMKM Indonesia

## 🎯 Tentang

TraceKu adalah platform tracking produk berbasis blockchain yang memungkinkan konsumen melihat perjalanan produk dari petani/produsen → distributor → toko → konsumen.

**Fitur Utama:**
- ✅ Tambah produk baru (petani/produsen)
- ✅ Update status pengiriman (distributor)
- ✅ Konfirmasi penerimaan (toko/konsumen)
- ✅ Scan QR untuk lihat history lengkap
- ✅ Data immutable di blockchain

## 🛠️ Tech Stack

| Layer | Technology |
|-------|------------|
| Smart Contract | Solidity 0.8.28 |
| Development | Hardhat |
| Network | Sepolia Testnet |
| Storage | IPFS (Pinata) |
| Frontend | Next.js + wagmi |
| Wallet | MetaMask |

## 🚀 Quick Start

```bash
# Install dependencies
npm install

# Compile contract
npx hardhat compile

# Run tests
npx hardhat test

# Deploy to Sepolia
npx hardhat run scripts/deploy.js --network sepolia
```

## 📁 Project Structure

```
traceku-contract/
├── contracts/
│   └── TraceKu.sol          # Smart contract
├── scripts/
│   └── deploy.js            # Deployment script
├── test/
│   └── TraceKu.test.js      # Unit tests
├── hardhat.config.js        # Hardhat configuration
├── .env.example             # Environment variables template
└── README.md
```

## 📋 Contract Functions

| Function | Description |
|----------|-------------|
| `createProduct()` | Tambah produk baru |
| `updateStatus()` | Update status produk |
| `getProduct()` | Ambil info produk |
| `getProductHistory()` | Ambil history lengkap |
| `getProductCount()` | Jumlah total produk |

## 🔗 Links

- **Frontend:** [traceku.vercel.app](https://traceku.vercel.app)
- **Contract:** [Sepolia Etherscan](https://sepolia.etherscan.io/address/CONTRACT_ADDRESS)
- **PRD:** [traceku-prd.md](./traceku-prd.md)

## 📄 License

MIT

---

**Indonesia Web3 Hackathon 2026** 🇮🇩
