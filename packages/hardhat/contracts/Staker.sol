// SPDX-License-Identifier: MIT
pragma solidity 0.8.20; //Do not change the solidity version as it negatively impacts submission grading

import "hardhat/console.sol";
import "./ExampleExternalContract.sol";

contract Staker {
    ExampleExternalContract public exampleExternalContract;

    mapping(address => uint256) public balances;

    uint256 public constant threshold = 1 ether;

    uint256 public deadline = block.timestamp + 72 hours;

    bool public openForWithdraw;

    event Stake(address indexed staker, uint256 amount);

    constructor(address exampleExternalContractAddress) {
        exampleExternalContract = ExampleExternalContract(exampleExternalContractAddress);
    }

    // Modifier: kiểm tra ExampleExternalContract chưa complete
    modifier notCompleted() {
        require(!exampleExternalContract.completed(), "Already completed");
        _;
    }

    // Hàm stake() - cho phép users gửi ETH
    function stake() public payable {
        require(block.timestamp < deadline, "Deadline has passed");
        balances[msg.sender] += msg.value;
        emit Stake(msg.sender, msg.value);
    }

    // Hàm execute() - chỉ gọi được sau deadline
    function execute() public notCompleted {
        require(block.timestamp >= deadline, "Deadline not reached");

        if (address(this).balance >= threshold) {
            // Đạt threshold → gửi ETH đến ExampleExternalContract
            exampleExternalContract.complete{value: address(this).balance}();
        } else {
            // Không đạt threshold → mở cho phép withdraw
            openForWithdraw = true;
        }
    }

    // Hàm withdraw() - cho phép users rút ETH nếu không đạt threshold
    function withdraw() public notCompleted {
        require(openForWithdraw, "Not open for withdraw");

        uint256 userBalance = balances[msg.sender];
        require(userBalance > 0, "No balance to withdraw");

        // Reset balance trước khi gửi (tránh reentrancy attack)
        balances[msg.sender] = 0;

        // Gửi ETH về cho user
        (bool success, ) = msg.sender.call{value: userBalance}("");
        require(success, "Withdraw failed");
    }

    // Trả về thời gian còn lại trước deadline
    function timeLeft() public view returns (uint256) {
        if (block.timestamp >= deadline) {
            return 0;
        }
        return deadline - block.timestamp;
    }

    // Hàm receive() - nhận ETH trực tiếp và gọi stake()
    receive() external payable {
        stake();
    }
}
