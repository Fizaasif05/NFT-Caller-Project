// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MoodNFTSCaller {

    address public nftContract;

    constructor(address _nftContract) {
        nftContract = _nftContract;
    }

    // 🔥 low level call
    function mintViaCall() public payable {

    uint256 beforeBalance = address(this).balance - msg.value;

    (bool success, ) = nftContract.call{value: msg.value}(
        abi.encodeWithSignature("mintNFTS()")
    );

    require(success, "Mint failed");

    uint256 refund = address(this).balance - beforeBalance;

    if(refund > 0){
        payable(msg.sender).transfer(refund);
    }
}

    // ✅ receive ETH
    receive() external payable {}
}