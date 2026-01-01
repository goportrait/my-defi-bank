// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/token/ERC20/ERC20.sol";

// 1. สร้างเหรียญ (Token)
contract MyToken is ERC20 {
    constructor() ERC20("My Gold", "GLD") {
        // เสกเหรียญ 1,000 เหรียญเข้ากระเป๋าคนสร้างทันที
        _mint(msg.sender, 1000 * 10**18);
    }
}

// 2. สร้างธนาคาร (Bank)
contract TokenBank {
    IERC20 public token; // ตัวแปรเก็บที่อยู่ของเหรียญ
    mapping(address => uint256) public balances; // สมุดบัญชีธนาคาร

    constructor(address _tokenAddress) {
        token = IERC20(_tokenAddress); // บอกธนาคารว่าเราใช้เหรียญอะไร
    }

    // ฝากเงิน
    function deposit(uint256 amount) public {
        // ดึงเงินจากกระเป๋าผู้ใช้ มาเข้าธนาคาร (ต้อง Approve ก่อน)
        bool success = token.transferFrom(msg.sender, address(this), amount);
        require(success, "Deposit failed");
        balances[msg.sender] += amount;
    }

    // ถอนเงิน
    function withdraw(uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        // โอนเงินคืนให้ผู้ใช้
        token.transfer(msg.sender, amount);
        balances[msg.sender] -= amount;
    }
}