// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/STBL_LT1_Issuer.sol";
import "../src/IERC20.sol";
import "../src/STBL_Structs.sol";
import "../src/ISTBL_Core.sol";
import "../src/ISTBL_LT1_AssetOracle.sol";

contract SimpleProxy {
    bytes32 private constant IMPLEMENTATION_SLOT = 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;
    constructor(address implementation, bytes memory initData) {
        assembly { sstore(IMPLEMENTATION_SLOT, implementation) }
        if (initData.length > 0) {
            (bool success, ) = implementation.delegatecall(initData);
            require(success, "Initialization failed");
        }
    }
    fallback() external payable {
        assembly {
            let impl := sload(IMPLEMENTATION_SLOT)
            calldatacopy(0, 0, calldatasize())
            let result := delegatecall(gas(), impl, 0, calldatasize(), 0, 0)
            returndatacopy(0, 0, returndatasize())
            switch result
            case 0 { revert(0, returndatasize()) }
            default { return(0, returndatasize()) }
        }
    }
    receive() external payable {}
}

contract STBL_LT1_IssuerBugTest is Test {
    STBL_LT1_Issuer public issuerImplementation;
    STBL_LT1_Issuer public issuer;
    SimpleProxy public issuerProxy;

    MockRegistry public registry;
    MockCore public core;
    MockYLD public yld;
    MockVault public vault;
    MockYieldDistributor public yieldDistributor;
    MockOracle public oracle;
    MockUSST public token; 
    
    address public user = address(0x1234);
    address public treasury = address(0x5678);
    
    uint256 public constant ASSET_ID = 1;
    uint256 public constant DEPOSIT_AMOUNT = 1000e18;
    uint256 public constant YIELD_DURATION = 30 days;
    uint256 public constant LOCK_DURATION = 90 days;
    
    function setUp() public {
        // 1. Deploy Mocks
        token = new MockUSST();
        token.grantMinter(address(this));
        
        registry = new MockRegistry();
        yld = new MockYLD();
        core = new MockCore(address(yld));
        yld.grantMinter(address(core));
        
        vault = new MockVault();
        yieldDistributor = new MockYieldDistributor();
        oracle = new MockOracle();
        
        // 2. Setup Registry Connections
        registry.setCore(address(core));
        registry.setYLDToken(address(yld));
        registry.setTreasury(treasury);
        
        // 3. Deploy Issuer
        issuerImplementation = new STBL_LT1_Issuer();
        bytes memory initData = abi.encodeWithSelector(
            STBL_LT1_Issuer.initialize.selector,
            ASSET_ID,
            address(registry)
        );
        issuerProxy = new SimpleProxy(address(issuerImplementation), initData);
        issuer = STBL_LT1_Issuer(address(issuerProxy));
        
        // 4. Setup Asset Data
        _setupAssetDefinition();
        
        // 5. Setup User Tokens
        token.mint(user, DEPOSIT_AMOUNT * 10);
        
        vm.startPrank(user);
        token.approve(address(issuer), DEPOSIT_AMOUNT * 10);
        vm.stopPrank();
    }

    function _setupAssetDefinition() internal {
        AssetDefinition memory assetDef;
        assetDef.id = ASSET_ID;
        assetDef.status = AssetStatus.ENABLED;
        assetDef.issuer = address(issuer); 
        assetDef.token = address(token);
        assetDef.vault = address(vault);
        assetDef.rewardDistributor = address(yieldDistributor);
        assetDef.oracle = address(oracle);
        
        // Fees & Durations
        assetDef.depositFees = 100; 
        assetDef.withdrawFees = 100;
        assetDef.yieldFees = 50; 
        assetDef.insuranceFees = 50;
        assetDef.duration = LOCK_DURATION;
        assetDef.yieldDuration = YIELD_DURATION;
        
        registry.setFullAssetData(ASSET_ID, assetDef);
        registry.setAssetActive(ASSET_ID, true);
    }
    
    function test_InvertedWithdrawalLogic() public {
        console.log("\n=== BUG PROOF: Inverted Withdrawal Duration Logic ===\n");
        
        // ============================================================
        // TEST 1: Early Withdrawal (Should FAIL but SUCCEEDS = BUG)
        // ============================================================
        vm.startPrank(user);
        uint256 nftId1 = issuer.deposit(DEPOSIT_AMOUNT);
        console.log("1. User deposited. NFT ID:", nftId1);
        
        // Warp to day 35 (after yield duration 30d, but before lock duration 90d)
        vm.warp(block.timestamp + YIELD_DURATION + 5 days);
        console.log("2. Time warped to day 35 (after yield 30d, before lock 90d)");
        
        YLD_Metadata memory meta1 = yld.getNFTData(nftId1);
        uint256 unlockTime1 = meta1.depositTimestamp + meta1.Fees.duration;
        console.log("   Lock Still Active:", unlockTime1 > block.timestamp ? "YES" : "NO");
        
        // BUG: This should REVERT (still locked) but will SUCCEED
        try issuer.withdraw(nftId1) {
            console.log(" Early withdrawal SUCCEEDED (should have failed!)");
            console.log("");
        } catch {
            console.log("FAILED: Early withdrawal reverted (correct behavior)");
            console.log("");
            revert("Test failed: Early withdrawal was blocked");
        }
        
        vm.stopPrank();
        
        // ============================================================
        // TEST 2: Post-Expiry Withdrawal (Should SUCCEED but FAILS = BUG)
        // ============================================================
        vm.startPrank(user);
        uint256 nftId2 = issuer.deposit(DEPOSIT_AMOUNT);
        console.log("3. User made 2nd deposit. NFT ID:", nftId2);
        
        // Warp to day 91 (after lock duration expired)
        vm.warp(block.timestamp + LOCK_DURATION + 1 days);
        console.log("4. Time warped to day 91 (after lock expired)");
        
        YLD_Metadata memory meta2 = yld.getNFTData(nftId2);
        uint256 unlockTime2 = meta2.depositTimestamp + meta2.Fees.duration;
        console.log("Lock Expired:", unlockTime2 < block.timestamp ? "YES" : "NO");
        
        // BUG: This should SUCCEED (lock expired) but will REVERT
        try issuer.withdraw(nftId2) {
            console.log("FAILED: Post-expiry withdrawal succeeded (correct behavior)");
            console.log("");
            revert("Test failed: Post-expiry withdrawal was allowed");
        } catch (bytes memory) {
            console.log("Post-expiry withdrawal REVERTED (should have succeeded!)");
            console.log("");
        }
        vm.stopPrank();
    }
}

contract MockRegistry {
    address private usstToken;
    address private yldToken;
    address private coreAddr; 
    address private treasuryAddr; 
    
    mapping(uint256 => AssetDefinition) private fullAssets; 
    mapping(uint256 => bool) private activeAssets;
    mapping(uint256 => uint256) private assetDeposits;
    
    function setUSSTToken(address _usst) external { usstToken = _usst; }
    function setYLDToken(address _yld) external { yldToken = _yld; }
    function setCore(address _core) external { coreAddr = _core; } 
    function setTreasury(address _treasury) external { treasuryAddr = _treasury; } 
    
    function setFullAssetData(uint256 assetId, AssetDefinition memory data) external {
        fullAssets[assetId] = data;
        activeAssets[assetId] = (data.status == AssetStatus.ENABLED);
    }

    function setAssetActive(uint256 assetId, bool status) external {
        activeAssets[assetId] = status;
        fullAssets[assetId].status = status ? AssetStatus.ENABLED : AssetStatus.DISABLED;
    }
    
    function fetchUSSTToken() external view returns (address) { return usstToken; }
    function fetchYLDToken() external view returns (address) { return yldToken; }
    function fetchCore() external view returns (address) { return coreAddr; } 
    function fetchTreasury() external view returns (address) { return treasuryAddr; } 
    
    function fetchAssetData(uint256 assetId) external view returns (AssetDefinition memory) {
        return fullAssets[assetId];
    }
    
    function isDepositLimitReached(uint256, uint256) external pure returns (bool) { return false; }
    function incrementAssetDeposits(uint256 assetId, uint256 amount) external { assetDeposits[assetId] += amount; }
    function decrementAssetDeposits(uint256 assetId, uint256 amount) external { assetDeposits[assetId] -= amount; }
    function getAssetDeposits(uint256 assetId) external view returns (uint256) { return assetDeposits[assetId]; }
    function trustedForwarder() external pure returns (address) { return address(0); }
    function hasRole(bytes32, address) external pure returns (bool) { return false; }
}

contract MockUSST {
    mapping(address => uint256) private balances;
    mapping(address => mapping(address => uint256)) private allowances;
    mapping(address => bool) private minters;
    uint256 private _totalSupply;
    
    string public name = "Mock USST";
    string public symbol = "MUSST";
    uint8 public decimals = 18;
    
    function grantMinter(address account) external { minters[account] = true; }
    
    function mint(address to, uint256 amount) external {
        balances[to] += amount;
        _totalSupply += amount;
    }
    
    function balanceOf(address account) external view returns (uint256) { return balances[account]; }
    function approve(address spender, uint256 amount) external returns (bool) {
        allowances[msg.sender][spender] = amount;
        return true;
    }
    function allowance(address owner, address spender) external view returns (uint256) {
        return allowances[owner][spender];
    }
    function transfer(address to, uint256 amount) external returns (bool) {
        balances[msg.sender] -= amount;
        balances[to] += amount;
        return true;
    }
    function transferFrom(address from, address to, uint256 amount) external returns (bool) {
        allowances[from][msg.sender] -= amount;
        balances[from] -= amount;
        balances[to] += amount;
        return true;
    }
}

contract MockYLD {
    mapping(uint256 => address) private owners;
    mapping(uint256 => YLD_Metadata) private metadataStore;
    mapping(address => bool) private minters;
    uint256 private nextTokenId = 1;
    
    function grantMinter(address account) external { minters[account] = true; }
    
    function mint(address to, YLD_Metadata memory metadata) external returns (uint256) {
        require(minters[msg.sender], "Not minter");
        uint256 tokenId = nextTokenId++;
        owners[tokenId] = to;
        metadataStore[tokenId] = metadata;
        return tokenId;
    }

    function ownerOf(uint256 tokenId) external view returns (address) { 
        return owners[tokenId]; 
    }

    function getNFTData(uint256 tokenId) external view returns (YLD_Metadata memory) {
        return metadataStore[tokenId];
    }
}

contract MockCore is iSTBL_Core {
    MockYLD public yld;
    
    constructor(address _yld) { 
        yld = MockYLD(_yld); 
    }
    
    function put(address sender, YLD_Metadata memory metadata) external returns (uint256) {
        return yld.mint(sender, metadata);
    }
    
    function exit(uint256, address, uint256, uint256) external {}
    function fetchRegistry() external pure returns (address) { return address(0); }
    function fetchUSIToken() external pure returns (address) { return address(0); }
    function fetchUSPToken() external pure returns (address) { return address(0); }
    function updateTrustedForwarder(address) external pure {}
}

contract MockVault {
    function depositERC20(address, YLD_Metadata memory) external {}
    function withdrawERC20(address, YLD_Metadata memory) external {}
}

contract MockYieldDistributor {
    function enableStaking(uint256, uint256) external {}
    function disableStaking(uint256, uint256) external {}
    function claim(uint256) external returns (uint256) {
        return 0;
    }
}

contract MockOracle is iSTBL_LT1_AssetOracle {
    uint256 private priceDecimals = 18;
    uint256 private priceThreshold = 1e18;
    bool private _oracleActive = true;
    
    function fetchForwardPrice(uint256 amount) external pure returns (uint256) { 
        return amount; 
    }
    
    function fetchInversePrice(uint256 amount) external pure returns (uint256) { 
        return amount; 
    }
    
    function fetchPrice() external pure returns (uint256) {
        return 1e18; 
    }
    
    function enableOracle() external { _oracleActive = true; }
    function disableOracle() external { _oracleActive = false; }
    function setPriceDecimals(uint256 _decimals) external { priceDecimals = _decimals; }
    function setPriceThreshold(uint256 _threshold) external { priceThreshold = _threshold; }
    function getPriceDecimals() external view returns (uint256) { return priceDecimals; }
}