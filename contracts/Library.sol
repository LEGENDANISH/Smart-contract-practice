
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;
library MathLibrary {
    function add(uint256 a , uint256 b )internal pure returns (uint256){
        return a+b;
    } 
}
contract Calculator {
    using MathLibrary for uint256;

    function addNumber(uint256 x ,uint256 y)public pure returns(uint256){
        return x.add(y);
    }
}