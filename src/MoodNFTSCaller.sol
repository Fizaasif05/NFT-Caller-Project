// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MoodNFTSCaller {

    address public nftContract;

    constructor(address _nftContract) {
        nftContract = _nftContract;
    }

    // 🔥 low level call
    function mintViaCall() public payable {

        (bool success, ) = nftContract.call{value: msg.value}(
            abi.encodeWithSignature("mintNFTS()")
        );

        require(success, "Mint failed");
    }

    // ✅ receive refund ETH
    receive() external payable {}
}