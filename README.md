# Assignment 06: NFT Marketplace (OpenZeppelin version)

5 Class Token (CTK) de kar 1 Class NFT (CNFT) kharido.

## Is version mein kya hai

```text
src/ClassToken.sol             OpenZeppelin ERC20
src/ClassNFT.sol               OpenZeppelin ERC721 + Ownable
src/NFTMarketplace.sol         SafeERC20 + Ownable + ReentrancyGuard
script/DeployNFTMarketplace.s.sol
test/NFTMarketplace.t.sol      9 test
lib/                           OpenZeppelin + forge-std andar bundled
```

**`forge install` bilkul nahi chalana.** Libraries zip ke andar pehle se hain.

## Pehle test chalao

```bash
cd 06-nft-marketplace-oz
forge test -vv
```

Expected: **9 passed; 0 failed**

## Sepolia deploy

`.env.example` ki copy bana kar `.env` banao aur sirf `PRIVATE_KEY` apni wali daalo. Private key kabhi chat ya GitHub par mat bhejna.

```bash
set -a; source .env; set +a
echo "$SEPOLIA_RPC_URL"
forge script script/DeployNFTMarketplace.s.sol --rpc-url "$SEPOLIA_RPC_URL" --broadcast --slow
```

Script chaar transaction bhejegi:

```text
1. ClassToken deploy        1,000 CTK tumhein milenge
2. ClassNFT deploy          malik tum hoge
3. NFTMarketplace deploy    malik tum hoge
4. NFT ki maliki marketplace ko, taake sirf woh mint kar sake
```

Output mein teen address print honge. Woh teen line `.env` mein paste kar do, phir dobara source karo:

```bash
set -a; source .env; set +a
```

## NFT kharido

Pehle marketplace ko 5 CTK kharch karne ki ijazat do:

```bash
cast send "$TOKEN_ADDRESS" "approve(address,uint256)" "$MARKETPLACE_ADDRESS" 5000000000000000000 --private-key "$PRIVATE_KEY" --rpc-url "$SEPOLIA_RPC_URL"
```

Phir NFT kharido:

```bash
cast send "$MARKETPLACE_ADDRESS" "buyNFT()" --private-key "$PRIVATE_KEY" --rpc-url "$SEPOLIA_RPC_URL"
```

## Jama token nikaalo

```bash
cast send "$MARKETPLACE_ADDRESS" "withdrawTokens()" --private-key "$PRIVATE_KEY" --rpc-url "$SEPOLIA_RPC_URL"
```

## Purane version se farq

- Token asal OpenZeppelin ERC-20 hai.
- NFT asal ERC-721 hai, transfer aur approve dono hain.
- Sirf marketplace mint kar sakta hai, `onlyOwner` tala hai.
- Marketplace mein jama token owner nikaal sakta hai.
- `buyNFT` par `nonReentrant` tala hai.
