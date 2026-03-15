# Shylit Token (SHLIT) — Smart Contract ERC-20

Smart contract ERC-20 untuk token **Shylit** dengan simbol **SHLIT**, dibangun menggunakan Solidity dan library OpenZeppelin.

---

## Informasi Token

| Atribut        | Nilai                                      |
|----------------|--------------------------------------------|
| Nama           | Shylit                                     |
| Simbol         | SHLIT                                      |
| Desimal        | 18 (standar ERC-20)                        |
| Total Supply   | 1.000.000.000 SHLIT (1 Miliar)             |
| Standar        | ERC-20                                     |
| Solidity       | ^0.8.20                                    |
| OpenZeppelin   | ^5.x                                       |

---

## Fitur Kontrak

- **ERC-20 Standar** — Transfer, approve, allowance
- **Burnable** — Pemegang token dapat membakar token mereka sendiri
- **Pausable** — Owner dapat menjeda/melanjutkan semua transfer
- **Ownable** — Kepemilikan kontrak dengan fungsi administratif
- **Permit (EIP-2612)** — Approval tanpa gas menggunakan tanda tangan

---

## Fungsi Utama

### `mint(address to, uint256 amount)` — *onlyOwner*
Minting token baru ke alamat tertentu. Tidak bisa melebihi `MAX_SUPPLY`.

### `burn(uint256 amount)`
Membakar token dari saldo pemanggil.

### `pause()` — *onlyOwner*
Menjeda semua transfer token.

### `unpause()` — *onlyOwner*
Melanjutkan semua transfer token.

### `permit(owner, spender, value, deadline, v, r, s)`
Approval tanpa gas menggunakan tanda tangan EIP-2612.

---

## Deploy dengan Hardhat

### 1. Install dependencies

```bash
npm install --save-dev hardhat @nomicfoundation/hardhat-toolbox
npm install @openzeppelin/contracts
```

### 2. Inisialisasi Hardhat

```bash
npx hardhat init
```

### 3. Salin file kontrak

Salin `ShylitToken.sol` ke folder `contracts/` di proyek Hardhat Anda.

### 4. Buat script deploy

Buat file `scripts/deploy.js`:

```javascript
const { ethers } = require("hardhat");

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying dengan akun:", deployer.address);

  const ShylitToken = await ethers.getContractFactory("ShylitToken");
  const token = await ShylitToken.deploy(deployer.address);
  await token.waitForDeployment();

  console.log("ShylitToken deployed ke:", await token.getAddress());
  console.log("Total Supply:", (await token.totalSupply()).toString());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
```

### 5. Deploy ke testnet (contoh: Sepolia)

Konfigurasi `hardhat.config.js`:

```javascript
require("@nomicfoundation/hardhat-toolbox");

module.exports = {
  solidity: "0.8.20",
  networks: {
    sepolia: {
      url: "https://sepolia.infura.io/v3/YOUR_INFURA_KEY",
      accounts: ["YOUR_PRIVATE_KEY"]
    }
  }
};
```

Jalankan deploy:

```bash
npx hardhat run scripts/deploy.js --network sepolia
```

---

## Struktur File

```
contracts/
├── ShylitToken.sol   # Smart contract utama
└── README.md         # Dokumentasi ini
```
