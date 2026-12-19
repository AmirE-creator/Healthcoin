
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract HealthRewards is Ownable {

    using SafeERC20 for IERC20;

    IERC20 public immutable healthCoin;

    uint256 public constant REWARD = 50 * 10**18;

    mapping(address => mapping(uint256 => bool))
        public completed;

    event RewardIssued(address participant, uint256 activityId);

    constructor(address tokenAddress) Ownable(msg.sender) {
        healthCoin = IERC20(tokenAddress);
    }

    function rewardActivity(
        address participant,
        uint256 activityId
    ) external onlyOwner {

        require(activityId >= 1 && activityId <= 4,
            "Invalid activity");

        require(!completed[participant][activityId],
            "Already rewarded");

        completed[participant][activityId] = true;

        healthCoin.safeTransfer(participant, REWARD);

        emit RewardIssued(participant, activityId);
    }
}
