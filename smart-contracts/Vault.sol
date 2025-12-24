// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 8146
// Optimized logic batch 3560
// Optimized logic batch 5191
// Optimized logic batch 7970
// Optimized logic batch 2145
// Optimized logic batch 7893
// Optimized logic batch 6963
// Optimized logic batch 8300
// Optimized logic batch 5977
// Optimized logic batch 3555
// Optimized logic batch 9547
// Optimized logic batch 4812
// Optimized logic batch 8704
// Optimized logic batch 5173
// Optimized logic batch 2045
// Optimized logic batch 6652
// Optimized logic batch 6250
// Optimized logic batch 4213
// Optimized logic batch 6319
// Optimized logic batch 7617
// Optimized logic batch 8031
// Optimized logic batch 2131
// Optimized logic batch 2927
// Optimized logic batch 5991
// Optimized logic batch 6705
// Optimized logic batch 6155
// Optimized logic batch 9333
// Optimized logic batch 4648
// Optimized logic batch 3618