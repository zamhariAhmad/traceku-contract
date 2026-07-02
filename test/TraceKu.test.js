import { expect } from "chai";
import hre from "hardhat";
const { ethers } = hre;

describe("TraceKu", function () {
  let traceKu;
  let owner, producer, distributor, store, consumer;

  beforeEach(async function () {
    [owner, producer, distributor, store, consumer] = await ethers.getSigners();
    const TraceKu = await ethers.getContractFactory("TraceKu");
    traceKu = await TraceKu.deploy();
  });

  describe("📦 Create Product", function () {
    it("Should create a product", async function () {
      await traceKu.connect(producer).createProduct(
        "Beras Organik",
        "Desa Sumberagung, Malang",
        "Beras organik premium grade A",
        "QmHash123"
      );

      const count = await traceKu.getProductCount();
      expect(count).to.equal(1n);

      const product = await traceKu.getProduct(1);
      expect(product.name).to.equal("Beras Organik");
      expect(product.origin).to.equal("Desa Sumberagung, Malang");
      expect(product.producer).to.equal(producer.address);
    });
  });

  describe("🔄 Update Status", function () {
    beforeEach(async function () {
      await traceKu.connect(producer).createProduct(
        "Beras Organik",
        "Desa Sumberagung, Malang",
        "Beras organik premium grade A",
        "QmHash123"
      );
    });

    it("Should update status to InTransit", async function () {
      await traceKu.connect(distributor).updateStatus(
        1,
        1, // InTransit
        "Gudang Distributor Malang",
        "Produk dijemput dari petani"
      );

      const product = await traceKu.getProduct(1);
      expect(product.currentStatus).to.equal(1n);
    });

    it("Should track full supply chain", async function () {
      // Producer → Distributor
      await traceKu.connect(distributor).updateStatus(1, 1, "Gudang Malang", "Diambil dari petani");
      // Distributor → Store
      await traceKu.connect(store).updateStatus(1, 2, "Toko Surabaya", "Sampai di toko");
      // Store → Consumer received
      await traceKu.connect(consumer).updateStatus(1, 3, "Rumah Konsumen", "Barang diterima");
      // Consumer verifies
      await traceKu.connect(consumer).updateStatus(1, 4, "Online", "Produk bagus, sesuai deskripsi");

      const product = await traceKu.getProduct(1);
      expect(product.currentStatus).to.equal(4n); // Verified

      const history = await traceKu.getProductHistory(1);
      expect(history.length).to.equal(5); // Created + 4 updates
    });
  });

  describe("🔍 Query", function () {
    it("Should return product history", async function () {
      await traceKu.connect(producer).createProduct("Kopi Arabika", "Aceh", "Kopi premium", "QmHash456");
      await traceKu.connect(distributor).updateStatus(1, 1, "Medan", "Dikirim");

      const history = await traceKu.getProductHistory(1);
      expect(history.length).to.equal(2);
      expect(history[0].status).to.equal(0n); // Created
      expect(history[1].status).to.equal(1n); // InTransit
    });
  });
});
