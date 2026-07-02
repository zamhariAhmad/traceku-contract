import hre from "hardhat";

async function main() {
  console.log("🚀 Deploying TraceKu contract...\n");

  const TraceKu = await hre.ethers.getContractFactory("TraceKu");
  const traceKu = await TraceKu.deploy();

  await traceKu.waitForDeployment();

  const address = await traceKu.getAddress();
  console.log(`✅ TraceKu deployed to: ${address}`);
  console.log(`\n📋 Sepolia Etherscan: https://sepolia.etherscan.io/address/${address}`);
  console.log(`\n💡 Save this address for frontend integration!`);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
