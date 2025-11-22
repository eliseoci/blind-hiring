// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;

import "hardhat/console.sol";

contract BlindMarket {
    struct Job {
        uint256 id;
        address employer;
        string description;
        uint256 bounty;
        bool isFilled;
    }

    uint256 public jobCount;
    mapping(uint256 => Job) public jobs;

    event JobPosted(uint256 indexed jobId, address indexed employer, uint256 bounty);

    function postJob(string memory _desc) public payable {
        require(bytes(_desc).length > 0, "Description cannot be empty");
        require(msg.value > 0, "Bounty must be greater than 0");

        jobCount++;
        jobs[jobCount] = Job(jobCount, msg.sender, _desc, msg.value, false);

        emit JobPosted(jobCount, msg.sender, msg.value);
    }
}
