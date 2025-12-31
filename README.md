# 🏗 Decentralized Staking Challenge

[![Scaffold-ETH 2](https://img.shields.io/badge/Scaffold--ETH%202-Built%20with-blue)](https://scaffoldeth.io/)
[![Solidity](https://img.shields.io/badge/Solidity-0.8.20-363636)](https://soliditylang.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Dự án hoàn thành Challenge #1 từ [SpeedRunEthereum](https://speedrunethereum.com/) - Xây dựng ứng dụng Staking phi tập trung.

## 🎯 Mô tả dự án

Đây là một ứng dụng staking đơn giản cho phép users stake ETH vào smart contract. Nếu tổng số ETH stake đạt **threshold (1 ETH)** trước **deadline (72 giờ)**, ETH sẽ được chuyển đến `ExampleExternalContract`. Ngược lại, users có thể rút lại ETH của mình.

### ✅ Các tính năng đã hoàn thành

- [x] **Checkpoint 1**: Implement `stake()` function
- [x] **Checkpoint 2**: Implement `execute()` và `withdraw()` functions
- [x] **Checkpoint 3**: Implement `timeLeft()` function
- [x] **Checkpoint 4**: Deploy lên Sepolia testnet

## 🔗 Links

- **GitHub**: [https://github.com/tangmanh891/Blockchain-Challenge1](https://github.com/tangmanh891/Blockchain-Challenge1)
- **SpeedRunEthereum Challenge**: [https://speedrunethereum.com/challenge/decentralized-staking](https://speedrunethereum.com/challenge/decentralized-staking)

---

## 📋 Yêu cầu hệ thống

- **Node.js** >= 20.18.3
- **Yarn** >= 3.2.3
- **Git**

## 🚀 Hướng dẫn chạy từng bước

### Bước 1: Clone repository

```bash
git clone https://github.com/tangmanh891/Blockchain-Challenge1.git
cd Blockchain-Challenge1
```

### Bước 2: Cài đặt dependencies

```bash
yarn install
```

### Bước 3: Chạy local blockchain (Terminal 1)

```bash
yarn chain
```

Lệnh này sẽ khởi động Hardhat Network - một blockchain local để phát triển.

### Bước 4: Deploy smart contracts (Terminal 2)

```bash
yarn deploy
```

### Bước 5: Chạy frontend (Terminal 3)

```bash
yarn start
```

Truy cập ứng dụng tại: **http://localhost:3000**

---

## 📁 Cấu trúc dự án

```
├── packages/
│   ├── hardhat/              # Smart contracts & scripts
│   │   ├── contracts/
│   │   │   ├── Staker.sol                    # Contract staking chính
│   │   │   └── ExampleExternalContract.sol   # Contract nhận ETH
│   │   ├── deploy/
│   │   └── deployments/sepolia/              # Thông tin deploy trên Sepolia
│   └── nextjs/               # Frontend Next.js
│       └── app/
│           └── stakings/     # Trang hiển thị staking events
└── package.json
```

---

## 📜 Smart Contracts

### Staker.sol

| Function | Mô tả |
|----------|-------|
| `stake()` | Gửi ETH vào contract (phải trước deadline) |
| `execute()` | Xử lý sau deadline: chuyển ETH hoặc mở withdraw |
| `withdraw()` | Rút ETH về nếu không đạt threshold |
| `timeLeft()` | Xem thời gian còn lại trước deadline |
| `balances(address)` | Xem số ETH đã stake của một địa chỉ |

**Các thông số quan trọng:**
- **Threshold**: 1 ETH
- **Deadline**: 72 giờ sau khi deploy

### ExampleExternalContract.sol

- `complete()` - Nhận ETH và đánh dấu completed
- `completed()` - Kiểm tra trạng thái hoàn thành

---

## 🔧 Các lệnh hữu ích

| Lệnh | Mô tả |
|------|-------|
| `yarn chain` | Chạy local blockchain |
| `yarn deploy` | Deploy contracts |
| `yarn deploy --network sepolia` | Deploy lên Sepolia testnet |
| `yarn start` | Chạy frontend |
| `yarn compile` | Compile smart contracts |
| `yarn test` | Chạy test |
| `yarn verify --network sepolia` | Verify contracts trên Etherscan |

---

## 🌐 Deploy lên Sepolia Testnet

1. Tạo file `.env` trong `packages/hardhat/`:
   ```
   DEPLOYER_PRIVATE_KEY=your_private_key
   ALCHEMY_API_KEY=your_alchemy_key
   ETHERSCAN_API_KEY=your_etherscan_key
   ```

2. Deploy:
   ```bash
   yarn deploy --network sepolia
   ```

3. Verify (optional):
   ```bash
   yarn verify --network sepolia
   ```

---

## 👨‍💻 Tác giả

- **GitHub**: [@tangmanh891](https://github.com/tangmanh891)

---

**Happy Staking!** 🎉
