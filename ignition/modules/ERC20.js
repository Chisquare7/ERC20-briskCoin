const { buildModule } = require("@nomicfoundation/hardhat-ignition/modules");

module.exports = buildModule("TokenDeploymentModule", (m) => {
  const tokenName = "BriskCoin";
  const tokenSymbol = "BRISK";
  const initialSupply = 10000000000000;

  const tokenContract = m.contract("TokenERC20", [
    tokenName,
    tokenSymbol,
    initialSupply,
  ]);

  return { tokenContract };
});
