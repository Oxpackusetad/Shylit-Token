// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";

/**
 * @title ShylitToken
 * @dev ERC-20 Token untuk Shylit (SHLIT)
 *
 * Fitur:
 * - ERC-20 standar (transfer, approve, allowance)
 * - Burnable: pemegang token dapat membakar token mereka sendiri
 * - Pausable: owner dapat menjeda semua transfer token
 * - Ownable: kontrak memiliki owner yang dapat melakukan tindakan administratif
 * - Permit: mendukung approval tanpa gas melalui tanda tangan (EIP-2612)
 *
 * Total Supply: 1.000.000.000 SHLIT (1 Miliar token)
 */
contract ShylitToken is ERC20, ERC20Burnable, ERC20Pausable, Ownable, ERC20Permit {
    uint256 public constant MAX_SUPPLY = 1_000_000_000 * 10 ** 18;

    constructor(address initialOwner)
        ERC20("Shylit", "SHLIT")
        Ownable(initialOwner)
        ERC20Permit("Shylit")
    {
        _mint(initialOwner, MAX_SUPPLY);
    }

    /**
     * @dev Menjeda semua transfer token.
     * Hanya dapat dipanggil oleh owner.
     */
    function pause() public onlyOwner {
        _pause();
    }

    /**
     * @dev Melanjutkan semua transfer token.
     * Hanya dapat dipanggil oleh owner.
     */
    function unpause() public onlyOwner {
        _unpause();
    }

    /**
     * @dev Minting token tambahan, tidak melebihi MAX_SUPPLY.
     * Hanya dapat dipanggil oleh owner.
     * @param to Alamat penerima token baru
     * @param amount Jumlah token yang akan di-mint (dalam satuan terkecil / wei)
     */
    function mint(address to, uint256 amount) public onlyOwner {
        require(totalSupply() + amount <= MAX_SUPPLY, "ShylitToken: melebihi batas maksimum supply");
        _mint(to, amount);
    }

    /**
     * @dev Override wajib karena ERC20 dan ERC20Pausable sama-sama mengoverride _update.
     */
    function _update(address from, address to, uint256 value)
        internal
        override(ERC20, ERC20Pausable)
    {
        super._update(from, to, value);
    }
}
