// SPDX-License-Identifier: MIT
// Farm Trace AI
// Built for Meta Earth (ME) Network
// Purpose: tamper-proof farm product traceability for African farmers and buyers
pragma solidity ^0.8.20;

contract FarmTrace {
    struct Product {
        uint256 id;
        string cropName;
        string farmerName;
        string location;
        string harvestDate;
        address farmer;
        bool exists;
    }

    uint256 public productCount;
    mapping(uint256 => Product) public products;

    event ProductRegistered(
        uint256 indexed id,
        string cropName,
        string farmerName,
        string location,
        string harvestDate,
        address indexed farmer
    );

    function registerProduct(
        string memory cropName,
        string memory farmerName,
        string memory location,
        string memory harvestDate
    ) public returns (uint256) {
        productCount++;
        products[productCount] = Product(
            productCount,
            cropName,
            farmerName,
            location,
            harvestDate,
            msg.sender,
            true
        );

        emit ProductRegistered(
            productCount,
            cropName,
            farmerName,
            location,
            harvestDate,
            msg.sender
        );

        return productCount;
    }

    function getProduct(uint256 id)
        public
        view
        returns (
            uint256,
            string memory,
            string memory,
            string memory,
            string memory,
            address
        )
    {
        require(products[id].exists, "Product not found");
        Product memory p = products[id];
        return (p.id, p.cropName, p.farmerName, p.location, p.harvestDate, p.farmer);
    }
}
