
source .env
forge build

echo "Compiling and deploying BoxV1 on Sepolia..."
BOXV1_ADDRESS=$(forge create src/BoxV1.sol:BoxV1 --rpc-url ${SEPOLIA_RPC_URL} --account myWallet --legacy --broadcast | awk '/Deployed to:/ {print $3}')
echo "Deploy Proxy with BoxV1 implementation on Sepolia..."
PROXY_ADDRESS=$(forge create lib/openzeppelin-contracts/contracts/proxy/ERC1967/ERC1967Proxy.sol:ERC1967Proxy --rpc-url ${SEPOLIA_RPC_URL} --account myWallet --legacy --broadcast --constructor-args ${BOXV1_ADDRESS} 0x | awk '/Deployed to:/ {print $3}')
echo "BoxV1 deployed at: $BOXV1_ADDRESS, Proxy deployed at: $PROXY_ADDRESS"

echo "Compiling and deploying BoxV2 on Sepolia..."
BOXV2_ADDRESS=$(forge create src/BoxV2.sol:BoxV2 --rpc-url ${SEPOLIA_RPC_URL} --account myWallet --legacy --broadcast | awk '/Deployed to:/ {print $3}')
echo "BoxV2 deployed at: $BOXV2_ADDRESS"

echo "Upgrading BoxV1 to BoxV2 on Sepolia..."
cast send $PROXY_ADDRESS --rpc-url ${SEPOLIA_RPC_URL} --account myWallet "upgradeToAndCall(address,bytes)" ${BOXV2_ADDRESS} 0x
echo "BoxV1 upgraded to BoxV2 on Sepolia"

echo "Verifying the Version of the Box contract on Sepolia..."
output=$(cast call $PROXY_ADDRESS --rpc-url ${SEPOLIA_RPC_URL} "getVersion()" | cast to-dec)
echo "Expected output: 2, Version Received: $output"