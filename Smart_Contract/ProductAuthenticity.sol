// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ProductAuthenticity {
    struct Product {
        string name;
        uint256 editionSize;
        uint256 editionNumber;
        address owner;
        bool exists;
    }

    mapping(string => Product) public products;
    address public manufacturer;

    // Events to track actions
    event ProductIssued(string productID, string name, uint256 editionSize, uint256 editionNumber, address owner);
    event ProductTransferred(string productID, address from, address to);

    constructor() {
        manufacturer = msg.sender;
    }

    function issueProduct(string memory productID, string memory name, uint256 editionSize, uint256 editionNumber) public {
        require(msg.sender == manufacturer, "Only manufacturer can issue products!");
        require(!products[productID].exists, "Product ID already exists!");
        require(editionNumber <= editionSize, "Invalid edition number!");
        products[productID] = Product(name, editionSize, editionNumber, msg.sender, true);
        emit ProductIssued(productID, name, editionSize, editionNumber, msg.sender);
    }

    function transferProduct(string memory productID, address newOwner) public {
        require(products[productID].exists, "Product does not exist!");
        require(products[productID].owner == msg.sender, "Not the owner!");
        require(newOwner != address(0), "Invalid new owner address!");
        address previousOwner = products[productID].owner;
        products[productID].owner = newOwner;
        emit ProductTransferred(productID, previousOwner, newOwner);
    }

    function verifyProduct(string memory productID) public view returns (string memory name, uint256 editionSize, uint256 editionNumber, address owner) {
        require(products[productID].exists, "Product does not exist!");
        Product memory p = products[productID];
        return (p.name, p.editionSize, p.editionNumber, p.owner);
    }
}