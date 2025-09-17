// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19; 

// types: boolean, uint, int, address, bytes
contract SimpleStorage {
    
    struct Person{
        uint256 favoriteNumber;
        string name;
    }

    uint256 public myfavoriteNumber;
    uint256[] public listOfFavoriteNumbers;
    Person[] public listOfPeople;
    //  Person[5] public listOfPeople; static array with 5 places

    function addPerson(uint256 _favNumber, string memory _name) public{
        listOfPeople.push(Person(_favNumber,_name));
        listOfFavoriteNumbers.push(_favNumber);
    }

    function store(uint256 _favoriteNumber) public {
        myfavoriteNumber = _favoriteNumber;
    }

    // view is only to see data from the blockchain 
    function retrieve() public view returns (uint256) {
        return myfavoriteNumber;
    }

}