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
    event Applied(uint256 indexed jobId, address indexed worker);

    struct Applicant {
        address workerAddress;
        string skills;
    }

    struct ApplicantView {
        string skills;
    }

    mapping(uint256 => Applicant[]) private jobApplicants;

    function postJob(string memory _desc) public payable {
        require(bytes(_desc).length > 0, "Description cannot be empty");
        require(msg.value > 0, "Bounty must be greater than 0");

        jobCount++;
        jobs[jobCount] = Job(jobCount, msg.sender, _desc, msg.value, false);

        emit JobPosted(jobCount, msg.sender, msg.value);
    }

    function apply(uint256 jobId, string memory _skills) public {
        require(jobId > 0 && jobId <= jobCount, "Job does not exist");
        require(!jobs[jobId].isFilled, "Job is already filled");
        require(msg.sender != jobs[jobId].employer, "Employer cannot apply");

        jobApplicants[jobId].push(Applicant(msg.sender, _skills));

        emit Applied(jobId, msg.sender);
    }

    function getApplicants(uint256 jobId) public view returns (ApplicantView[] memory) {
        require(jobId > 0 && jobId <= jobCount, "Job does not exist");

        Applicant[] storage apps = jobApplicants[jobId];
        ApplicantView[] memory publicApps = new ApplicantView[](apps.length);

        for (uint256 i = 0; i < apps.length; i++) {
            publicApps[i] = ApplicantView(apps[i].skills);
        }

        return publicApps;
    }
}
