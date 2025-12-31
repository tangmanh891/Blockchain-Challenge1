# 🏗 Decentralized Staking Challenge

Dự án Scaffold-ETH 2 - Thử thách xây dựng ứng dụng Staking phi tập trung.

## 📋 Yêu cầu hệ thống

- **Node.js** >= 20.18.3
- **Yarn** >= 3.2.3
- **Git**

## 🚀 Hướng dẫn chạy từng bước

### Bước 1: Cài đặt dependencies

```bash
yarn install
```

### Bước 2: Chạy local blockchain (Terminal 1)

Mở terminal đầu tiên và chạy:

```bash
yarn chain
```

Lệnh này sẽ khởi động Hardhat Network - một blockchain local để phát triển.

### Bước 3: Deploy smart contracts (Terminal 2)

Mở terminal thứ hai và chạy:

```bash
yarn deploy
```

Lệnh này sẽ deploy các smart contracts:
- `ExampleExternalContract.sol` - Contract nhận ETH khi staking đạt threshold
- `Staker.sol` - Contract chính cho việc staking

### Bước 4: Chạy frontend (Terminal 3)

Mở terminal thứ ba và chạy:

```bash
yarn start
```

Truy cập ứng dụng tại: **http://localhost:3000**

---

## 📁 Cấu trúc dự án

```
├── packages/
│   ├── hardhat/           # Smart contracts & scripts
│   │   ├── contracts/
│   │   │   ├── Staker.sol
│   │   │   └── ExampleExternalContract.sol
│   │   └── deploy/
│   └── nextjs/            # Frontend Next.js
└── package.json
```

---

## 🔧 Các lệnh hữu ích khác

| Lệnh | Mô tả |
|------|-------|
| `yarn compile` | Compile smart contracts |
| `yarn test` | Chạy test cho smart contracts |
| `yarn hardhat:clean` | Xóa cache và artifacts |
| `yarn format` | Format code |
| `yarn lint` | Kiểm tra linting |

---

## 📜 Mô tả Smart Contracts

### Staker.sol

Contract cho phép users stake ETH với các chức năng:

- **`stake()`** - Gửi ETH vào contract (trước deadline)
- **`execute()`** - Kiểm tra và xử lý sau deadline:
  - Nếu đạt `threshold` (1 ETH): Gửi ETH đến ExampleExternalContract
  - Nếu không đạt: Mở cho phép rút tiền
- **`withdraw()`** - Rút ETH về nếu không đạt threshold
- **`timeLeft()`** - Xem thời gian còn lại trước deadline

### ExampleExternalContract.sol

Contract đích nhận ETH khi staking thành công:
- **`complete()`** - Nhận ETH và đánh dấu completed

**Happy coding!** 🎉
