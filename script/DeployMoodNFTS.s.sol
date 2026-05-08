// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {MoodNFTS} from "../src/MoodNFTS.sol";
import {MoodNFTSCaller} from "../src/MoodNFTSCaller.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract DeployMoodNFTS is Script {

    function run() external returns (MoodNFTS, MoodNFTSCaller) {

        // 📁 SVG files read
        string memory sadSvg = vm.readFile("./img/dynamicNft/sad.svg");
        string memory happySvg = vm.readFile("./img/dynamicNft/happy.svg");

        // 🔗 Sepolia ETH/USD Price Feed
        address priceFeed = 0x694AA1769357215DE4FAC081bf1f309aDC325306;

        vm.startBroadcast();

        // 1️⃣ Deploy NFT contract
        MoodNFTS moodNfts = new MoodNFTS(
            svgToBase64(sadSvg),
            svgToBase64(happySvg),
            priceFeed
        );

        // 2️⃣ Deploy Caller contract
       MoodNFTSCaller caller = new MoodNFTSCaller(address(moodNfts));

        vm.stopBroadcast();

        return (moodNfts, caller);
    }

    // 🔁 SVG → Base64
    function svgToBase64(string memory svg) public pure returns (string memory) {
        return Base64.encode(bytes(svg));
    }
}