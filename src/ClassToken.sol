// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/// @title ClassToken
/// @notice OpenZeppelin ERC20 par bana token. Saari supply deployer ko milti hai.
contract ClassToken is ERC20 {
    uint256 public constant INITIAL_SUPPLY = 1_000 * 10 ** 18;

    constructor() ERC20("Class Token", "CTK") {
        _mint(msg.sender, INITIAL_SUPPLY);
    }
}
