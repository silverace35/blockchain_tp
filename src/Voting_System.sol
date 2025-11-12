// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract Voting_System {

    struct Candidate {
        uint id;
        string name;
        uint voteCount;
    }

    mapping (uint => Candidate) public candidates;
    mapping (address => bool) voters;
    uint[] candidateIterator;
    address owner;

    event candidateAdded(uint id, string name);
    event voted(address voter, uint candidateId);

    error VoteToUndefinedCandidate();
    error UnauthaurizedCandidateAddition();
    error UserAllreadyVoted();

    constructor() {
        owner = msg.sender;
    }

    function AddCandidate(string calldata name) public {
        if (msg.sender != owner) revert UnauthaurizedCandidateAddition();
        uint id = candidateIterator.length;
        candidates[id] = Candidate(id, name, 0);
        candidateIterator.push(id);
        emit candidateAdded(id, name);
    }

    function Vote(uint candidateId) public {
        if (voters[msg.sender]) revert UserAllreadyVoted();
        if (candidateId >= candidateIterator.length) revert VoteToUndefinedCandidate();
        voters[msg.sender] = true;
        candidates[candidateId].voteCount++;
        emit voted(msg.sender, candidateId);
    }

    function DisplayVotesState() public view returns (Candidate[] memory) {
        Candidate[] memory result = new Candidate[](candidateIterator.length);
        for (uint i = 0; i < candidateIterator.length; i++) {
            result[i] = candidates[candidateIterator[i]];
        }
        return result;
    }
}