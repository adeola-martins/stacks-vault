;; StacksVault revolutionizes Bitcoin DeFi by bringing sophisticated       
;; derivatives trading directly to Bitcoin through Stacks smart contracts. 
;;                                                                          
;; Core Features:                                                           
;; - Bitcoin-secured derivative positions with STX collateral              
;; - Automated settlement mechanisms with built-in margin management       
;; - Decentralized price feeds for trustless position resolution           
;; - Multi-signature governance with emergency protocols                   
;; - Gas-optimized execution for minimal transaction costs                 
;;                                                                          
;; Innovation Highlights:                                                   
;; - First fully decentralized derivatives platform on Bitcoin L2         
;; - Non-custodial margin system with instant liquidity release            
;; - Advanced risk management through dynamic collateralization            
;; - Cross-chain compatibility for Bitcoin ecosystem expansion             

;; SECURITY & ACCESS CONTROL FRAMEWORK

;; Primary platform administrator with elevated privileges
(define-constant CONTRACT_ADMIN tx-sender)

;; ERROR HANDLING SYSTEM - COMPREHENSIVE VALIDATION FRAMEWORK

(define-constant ERR_UNAUTHORIZED_ACCESS (err u1000))
(define-constant ERR_INVALID_POSITION_ID (err u1001))
(define-constant ERR_POSITION_EXPIRED (err u1002))
(define-constant ERR_POSITION_ALREADY_SETTLED (err u1003))
(define-constant ERR_INSUFFICIENT_BALANCE (err u1004))
(define-constant ERR_INVALID_EXPIRATION_TIME (err u1005))
(define-constant ERR_INVALID_STRIKE_PRICE (err u1006))
(define-constant ERR_NOT_POSITION_HOLDER (err u1007))
(define-constant ERR_INVALID_PREMIUM (err u1008))
(define-constant ERR_INVALID_CONTRACT_SIZE (err u1009))
(define-constant ERR_UNSUPPORTED_POSITION_TYPE (err u1010))
(define-constant ERR_MARGIN_REQUIREMENT_NOT_MET (err u1011))
(define-constant ERR_NOT_POSITION_ORIGINATOR (err u1012))
(define-constant ERR_POSITION_NOT_FOUND (err u1013))
(define-constant ERR_PLATFORM_MAINTENANCE_MODE (err u1014))
(define-constant ERR_INVALID_PRICE_FEED (err u1015))
(define-constant ERR_COLLATERAL_LOCKED (err u1016))

;; DERIVATIVE INSTRUMENT CLASSIFICATIONS

;; Call options - bullish positions with upside exposure
(define-constant POSITION_TYPE_CALL u1)
;; Put options - bearish positions with downside protection  
(define-constant POSITION_TYPE_PUT u2)

;; POSITION LIFECYCLE STATES

(define-constant STATUS_ACTIVE u1)        ;; Position is live and tradeable
(define-constant STATUS_EXERCISED u2)     ;; Position has been settled
(define-constant STATUS_EXPIRED u3)       ;; Position reached maturity

;; PROTOCOL RISK PARAMETERS & SAFETY LIMITS

(define-constant MIN_EXPIRATION_BLOCKS u144)     ;; ~1 day minimum exposure
(define-constant MAX_EXPIRATION_BLOCKS u52560)   ;; ~1 year maximum exposure
(define-constant MIN_STRIKE_PRICE u1000)         ;; Minimum viable strike (0.001 STX)
(define-constant MAX_STRIKE_PRICE u100000000)    ;; Maximum viable strike (100 STX)
(define-constant MIN_CONTRACT_SIZE u1)            ;; Smallest tradeable unit
(define-constant MAX_CONTRACT_SIZE u1000000)      ;; Largest single position

;; PLATFORM OPERATIONAL CONTROLS

(define-data-var platform-maintenance-active bool false)
(define-data-var emergency-mode-active bool false)

;; CORE DATA ARCHITECTURE - OPTIMIZED FOR BITCOIN L2 EFFICIENCY

;; Primary derivative positions registry with integrated margin tracking
(define-map derivative-positions-registry
  { position-id: uint }
  {
    originator: principal,               ;; Position creator and collateral provider
    current-holder: principal,           ;; Current position owner
    strike-price: uint,                  ;; Exercise price in microSTX
    premium-amount: uint,                ;; Cost to acquire position
    expiration-block: uint,              ;; Block height at expiration
    position-type: uint,                 ;; Call or Put classification
    current-status: uint,                ;; Active, Exercised, or Expired
    contract-size: uint,                 ;; Number of units in position
    creation-block: uint,                ;; Block when position was minted
    collateral-amount: uint,             ;; Locked margin for settlement
    collateral-status: bool              ;; Whether collateral is frozen
  }
)

;; Collateral management system for position originators
(define-map originator-collateral-ledger
  { originator: principal }
  { 
    total-locked-collateral: uint,       ;; Sum of all frozen collateral
    available-balance: uint              ;; Free collateral for new positions
  }
)