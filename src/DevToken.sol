 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title DevToken
 * @author jabirfirdaus
 * @notice Token ERC-20 sederhana dengan fitur mint dan burn
 */
contract DevToken is ERC20, Ownable {
    
    uint256 public constant MAX_SUPPLY = 1_000_000 * 10 ** 18;

    error ExceedsMaxSupply(uint256 requested, uint256 available);
    error ZeroAmount();

    event TokensMinted(address indexed to, uint256 amount);
    event TokensBurned(address indexed from, uint256 amount);

    constructor(address initialOwner) 
        ERC20("DevToken", "DVT") 
        Ownable(initialOwner) 
    {}

    /**
     * @notice Mint token baru — hanya bisa dipanggil owner
     * @param to Alamat penerima token
     * @param amount Jumlah token (dalam wei, bukan ether)
     */
    function mint(address to, uint256 amount) external onlyOwner {
        if (amount == 0) revert ZeroAmount();
        
        uint256 available = MAX_SUPPLY - totalSupply();
        if (amount > available) revert ExceedsMaxSupply(amount, available);
        
        _mint(to, amount);
        emit TokensMinted(to, amount);
    }

    /**
     * @notice Burn token milik sendiri
     * @param amount Jumlah token yang ingin dibakar
     */
    function burn(uint256 amount) external {
        if (amount == 0) revert ZeroAmount();
        _burn(msg.sender, amount);
        emit TokensBurned(msg.sender, amount);
    }

    /**
     * @notice Cek sisa supply yang masih bisa di-mint
     */
    function remainingSupply() external view returns (uint256) {
        return MAX_SUPPLY - totalSupply();
    }
}