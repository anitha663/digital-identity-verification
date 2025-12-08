// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract IdentityVerification {

    struct User {
        string name;
        string idHash;  
        bool verified;
    }

    mapping(address => User) public users;

    function register(string memory _name, string memory _hash) public {
        users[msg.sender] = User(_name, _hash, false);
    }

    function verifyUser(address _user) public {
        users[_user].verified = true;
    }

    function getUser(address _user)
        public view returns(string memory, string memory, bool)
    {
        User memory u = users[_user];
        return (u.name, u.idHash, u.verified);
    }
}
