# StacksVault 🚀

**The first fully decentralized derivatives trading platform on Bitcoin Layer 2**

StacksVault revolutionizes Bitcoin DeFi by bringing sophisticated derivatives trading directly to Bitcoin through Stacks smart contracts, enabling non-custodial options trading with Bitcoin-secured settlements.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Clarity](https://img.shields.io/badge/Clarity-v3-blue.svg)](https://clarity-lang.org/)
[![Tests](https://img.shields.io/badge/Tests-Vitest-green.svg)](https://vitest.dev/)

## 🌟 Key Features

- **Bitcoin-Secured Derivatives**: Trade call and put options with STX collateral backed by Bitcoin security
- **Non-Custodial Architecture**: Advanced margin system with instant liquidity release
- **Automated Settlement**: Built-in margin management with decentralized price feeds
- **Gas-Optimized**: Minimal transaction costs for efficient trading
- **Emergency Protocols**: Multi-signature governance with emergency shutdown capabilities
- **Secondary Market**: Full position transfer and trading infrastructure

## 🏗️ System Overview

StacksVault implements a comprehensive derivatives trading system with three core components:

### 1. Position Management Engine

- **Minting**: Create new call/put options with collateral requirements
- **Trading**: Secondary market for position transfers
- **Settlement**: Automated exercise and expiration handling

### 2. Collateral Management System

- **Non-Custodial**: Users maintain control of their collateral
- **Dynamic Requirements**: Type-specific margin calculations
- **Instant Release**: Automated collateral unlocking upon settlement

### 3. Risk Management Framework

- **Position Limits**: Configurable size and expiration constraints
- **Price Validation**: Strike price bounds and sanity checks
- **Emergency Controls**: Platform maintenance and emergency modes

## 📋 Contract Architecture

### Core Data Structures

#### Position Registry

```clarity
{
  position-id: uint,
  originator: principal,        // Position creator
  current-holder: principal,    // Current owner
  strike-price: uint,          // Exercise price (microSTX)
  premium-amount: uint,        // Acquisition cost
  expiration-block: uint,      // Maturity block height
  position-type: uint,         // CALL (u1) or PUT (u2)
  current-status: uint,        // ACTIVE/EXERCISED/EXPIRED
  contract-size: uint,         // Position size
  collateral-amount: uint,     // Locked margin
  collateral-status: bool      // Lock status
}
```

#### Collateral Ledger

```clarity
{
  originator: principal,
  total-locked-collateral: uint,   // Frozen margin
  available-balance: uint          // Free collateral
}
```

#### Price Oracle

```clarity
{
  feed-block-height: uint,
  stx-price-microunits: uint,     // Current STX price
  feed-timestamp: uint,           // Update block
  oracle-reporter: principal      // Price provider
}
```

### Position Types

| Type | Description | Collateral Model |
|------|-------------|------------------|
| **CALL** | Bullish options with upside exposure | Underlying equivalent |
| **PUT** | Bearish options with downside protection | Cash-secured (full strike value) |

### Position Lifecycle States

| State | Description | Actions Available |
|-------|-------------|-------------------|
| **ACTIVE** | Live and tradeable | Transfer, Exercise |
| **EXERCISED** | Settled by holder | View only |
| **EXPIRED** | Reached maturity | Cleanup |

## 🔧 Core Functions

### Position Management

#### Mint New Position

```clarity
(mint-derivative-position 
  strike-price        ;; Exercise price (microSTX)
  premium-amount      ;; Cost to acquire
  expiration-block    ;; Maturity block
  position-type       ;; CALL or PUT
  contract-size)      ;; Position size
```

#### Acquire Position

```clarity
(acquire-position position-id)  ;; Purchase from originator
```

#### Transfer Position

```clarity
(transfer-position-ownership position-id new-holder)
```

### Exercise & Settlement

#### Exercise Call Option

```clarity
(exercise-call-position position-id)
```

#### Exercise Put Option

```clarity
(exercise-put-position position-id)
```

#### Process Expired Position

```clarity
(process-expired-position position-id)
```

### Collateral Operations

#### Deposit Collateral

```clarity
(deposit-collateral amount)     ;; Add margin to account
```

#### Withdraw Collateral

```clarity
(withdraw-collateral amount)    ;; Remove available margin
```

### Read-Only Functions

#### Position Details

```clarity
(get-position-details position-id)      ;; Full position info
(get-collateral-status originator)      ;; Margin status
(get-platform-status)                   ;; System state
(get-price-feed block-height)           ;; Oracle data
```

## ⚙️ Configuration Parameters

### Position Limits

| Parameter | Value | Description |
|-----------|--------|-------------|
| `MIN_EXPIRATION_BLOCKS` | 144 | ~1 day minimum |
| `MAX_EXPIRATION_BLOCKS` | 52,560 | ~1 year maximum |
| `MIN_STRIKE_PRICE` | 1,000 | 0.001 STX minimum |
| `MAX_STRIKE_PRICE` | 100,000,000 | 100 STX maximum |
| `MIN_CONTRACT_SIZE` | 1 | Smallest unit |
| `MAX_CONTRACT_SIZE` | 1,000,000 | Largest position |

### Platform Economics

- **Default Fee**: 1% (100 basis points)
- **Maximum Fee**: 10% (1,000 basis points)
- **Fee Distribution**: Platform treasury

## 🚀 Getting Started

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) - Stacks development environment
- [Node.js](https://nodejs.org/) v16+ - For testing framework
- [Git](https://git-scm.com/) - Version control

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/adeola-martins/stacks-vault.git
   cd stacks-vault
   ```

2. **Install dependencies**

   ```bash
   npm install
   ```

3. **Check contract syntax**

   ```bash
   clarinet check
   ```

4. **Run tests**

   ```bash
   npm test
   ```

### Development Workflow

1. **Start development environment**

   ```bash
   clarinet console
   ```

2. **Deploy to testnet**

   ```bash
   clarinet integrate
   ```

3. **Run continuous testing**

   ```bash
   npm run test:watch
   ```

## 🧪 Testing

The project includes comprehensive test coverage using Vitest and Clarinet SDK:

```bash
# Run all tests
npm test

# Run tests with coverage report
npm run test:report

# Watch mode for development
npm run test:watch
```

### Test Categories

- **Unit Tests**: Individual function validation
- **Integration Tests**: End-to-end workflows
- **Edge Cases**: Boundary condition testing
- **Security Tests**: Access control validation

## 🔒 Security Features

### Access Control

- **Admin Privileges**: Platform configuration and emergency controls
- **Position Ownership**: Strict holder validation for transfers and exercise
- **Collateral Protection**: Non-custodial margin management

### Emergency Protocols

- **Maintenance Mode**: Platform upgrades and maintenance
- **Emergency Shutdown**: Complete platform halt capability
- **Fee Management**: Dynamic fee adjustment with limits

### Validation Framework

- **Input Sanitization**: Comprehensive parameter validation
- **State Verification**: Position lifecycle enforcement
- **Economic Security**: Collateral requirement validation

## 📊 Error Codes

| Code | Constant | Description |
|------|----------|-------------|
| 1000 | `ERR_UNAUTHORIZED_ACCESS` | Permission denied |
| 1001 | `ERR_INVALID_POSITION_ID` | Position not found |
| 1002 | `ERR_POSITION_EXPIRED` | Past expiration |
| 1003 | `ERR_POSITION_ALREADY_SETTLED` | Already exercised |
| 1004 | `ERR_INSUFFICIENT_BALANCE` | Inadequate funds |
| 1005 | `ERR_INVALID_EXPIRATION_TIME` | Invalid maturity |
| 1006 | `ERR_INVALID_STRIKE_PRICE` | Strike out of bounds |
| 1007 | `ERR_NOT_POSITION_HOLDER` | Not position owner |
| 1008 | `ERR_INVALID_PREMIUM` | Invalid premium amount |
| 1009 | `ERR_INVALID_CONTRACT_SIZE` | Size out of bounds |
| 1010 | `ERR_UNSUPPORTED_POSITION_TYPE` | Invalid type |
| 1011 | `ERR_MARGIN_REQUIREMENT_NOT_MET` | Insufficient collateral |
| 1012 | `ERR_NOT_POSITION_ORIGINATOR` | Not position creator |
| 1013 | `ERR_POSITION_NOT_FOUND` | Position doesn't exist |
| 1014 | `ERR_PLATFORM_MAINTENANCE_MODE` | Platform offline |
| 1015 | `ERR_INVALID_PRICE_FEED` | Invalid oracle data |
| 1016 | `ERR_COLLATERAL_LOCKED` | Collateral frozen |

## 🛣️ Roadmap

### Phase 1: Core Platform ✅

- [x] Basic options minting and trading
- [x] Collateral management system
- [x] Position transfer mechanism
- [x] Exercise and settlement

### Phase 2: Advanced Features 🚧

- [ ] Automated market making
- [ ] Cross-chain oracle integration
- [ ] Advanced order types
- [ ] Yield farming integration

### Phase 3: Ecosystem Expansion 📋

- [ ] Multi-asset support
- [ ] Institutional features
- [ ] Mobile SDK
- [ ] Analytics dashboard

## 🤝 Contributing

We welcome contributions from the community! Please read our [Contributing Guide](CONTRIBUTING.md) for details on:

- Code style and standards
- Testing requirements
- Pull request process
- Issue reporting

### Development Guidelines

1. Fork the repository
2. Create a feature branch
3. Write comprehensive tests
4. Follow Clarity best practices
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙋‍♂️ Support

- **Documentation**: [GitHub Wiki](https://github.com/adeola-martins/stacks-vault/wiki)
- **Issues**: [GitHub Issues](https://github.com/adeola-martins/stacks-vault/issues)
- **Discussions**: [GitHub Discussions](https://github.com/adeola-martins/stacks-vault/discussions)
- **Discord**: [Community Server](https://discord.gg/stacksvault)

## 🏆 Acknowledgments

- **Stacks Foundation** - For the robust Bitcoin L2 infrastructure
- **Clarity Language** - For secure smart contract development
- **Bitcoin Community** - For inspiring decentralized finance innovation
- **Contributors** - For making this project possible
