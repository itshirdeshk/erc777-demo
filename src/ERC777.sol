// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import { ERC777 } from "openzeppelin-contracts/contracts/token/ERC777/ERC777.sol";

/// @title MyToken - Example ERC777 Token
contract MyToken is ERC777 {
    constructor(
        uint256 initialSupply,
        address[] memory defaultOperators
    )
        ERC777("MyToken", "MTK", defaultOperators)
    {
        _mint(msg.sender, initialSupply, "", "");
    }
}
