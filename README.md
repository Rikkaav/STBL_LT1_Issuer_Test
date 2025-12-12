=

## Test

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test --match-contract STBL_LT1_IssuerBugTest -vvvv 
```

```solidity
> forge test --match-contract STBL_LT1_IssuerBugTest -vvvv
[⠊] Compiling...
No files changed, compilation skipped

Ran 1 test for test/STBL_LT1_Issuer.t.sol:STBL_LT1_IssuerBugTest
[PASS] test_InvertedWithdrawalLogic() (gas: 1110630)
Logs:
  
=== BUG PROOF: Inverted Withdrawal Duration Logic ===

  1. User deposited. NFT ID: 1
  2. Time warped to day 35 (after yield 30d, before lock 90d)
     Lock Still Active: YES
   Early withdrawal SUCCEEDED (should have failed!)
  
  3. User made 2nd deposit. NFT ID: 2
  4. Time warped to day 91 (after lock expired)
  Lock Expired: YES
  Post-expiry withdrawal REVERTED (should have succeeded!)
  

Traces:
  [1110630] STBL_LT1_IssuerBugTest::test_InvertedWithdrawalLogic()
    ├─ [0] console::log("\n=== BUG PROOF: Inverted Withdrawal Duration Logic ===\n") [staticcall]
    │   └─ ← [Stop]
    ├─ [0] VM::startPrank(0x0000000000000000000000000000000000001234)
    │   └─ ← [Return]
    ├─ [501314] SimpleProxy::fallback(1000000000000000000000 [1e21])
    │   ├─ [496509] STBL_LT1_Issuer::deposit(1000000000000000000000 [1e21]) [delegatecall]
    │   │   ├─ [446] MockRegistry::trustedForwarder() [staticcall]
    │   │   │   └─ ← [Return] 0x0000000000000000000000000000000000000000
    │   │   ├─ [44892] MockRegistry::fetchAssetData(1) [staticcall]
    │   │   │   └─ ← [Return] AssetDefinition({ id: 1, name: "", description: "", contractType: 0, isAggreagated: false, status: 2, cut: 0, limit: 0, token: 0x5615dEB798BB3E4dFa0139dFa1b3D433Cc23b72f, issuer: 0x03A6a84cD762D9707A21605b548aaaB891562aAb, rewardDistributor: 0xa0Cb889707d426A7A386870A03bc70d1b0697598, oracle: 0x1d1499e622D69689cdf9004d05Ec547d650Ff211, vault: 0xc7183455a4C133Ae270771860664b6B7ec320bB1, depositFees: 100, withdrawFees: 100, yieldFees: 50, insuranceFees: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6], additionalBuffer: 0x })
    │   │   ├─ [8892] MockRegistry::fetchAssetData(1) [staticcall]
    │   │   │   └─ ← [Return] AssetDefinition({ id: 1, name: "", description: "", contractType: 0, isAggreagated: false, status: 2, cut: 0, limit: 0, token: 0x5615dEB798BB3E4dFa0139dFa1b3D433Cc23b72f, issuer: 0x03A6a84cD762D9707A21605b548aaaB891562aAb, rewardDistributor: 0xa0Cb889707d426A7A386870A03bc70d1b0697598, oracle: 0x1d1499e622D69689cdf9004d05Ec547d650Ff211, vault: 0xc7183455a4C133Ae270771860664b6B7ec320bB1, depositFees: 100, withdrawFees: 100, yieldFees: 50, insuranceFees: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6], additionalBuffer: 0x })
    │   │   ├─ [8892] MockRegistry::fetchAssetData(1) [staticcall]
    │   │   │   └─ ← [Return] AssetDefinition({ id: 1, name: "", description: "", contractType: 0, isAggreagated: false, status: 2, cut: 0, limit: 0, token: 0x5615dEB798BB3E4dFa0139dFa1b3D433Cc23b72f, issuer: 0x03A6a84cD762D9707A21605b548aaaB891562aAb, rewardDistributor: 0xa0Cb889707d426A7A386870A03bc70d1b0697598, oracle: 0x1d1499e622D69689cdf9004d05Ec547d650Ff211, vault: 0xc7183455a4C133Ae270771860664b6B7ec320bB1, depositFees: 100, withdrawFees: 100, yieldFees: 50, insuranceFees: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6], additionalBuffer: 0x })
    │   │   ├─ [2555] MockUSST::decimals() [staticcall]
    │   │   │   └─ ← [Return] 18
    │   │   ├─ [2454] MockOracle::getPriceDecimals() [staticcall]
    │   │   │   └─ ← [Return] 18
    │   │   ├─ [333] MockOracle::fetchPrice() [staticcall]
    │   │   │   └─ ← [Return] 1000000000000000000 [1e18]
    │   │   ├─ [333] MockOracle::fetchPrice() [staticcall]
    │   │   │   └─ ← [Return] 1000000000000000000 [1e18]
    │   │   ├─ [454] MockOracle::getPriceDecimals() [staticcall]
    │   │   │   └─ ← [Return] 18
    │   │   ├─ [5467] MockVault::depositERC20(0x0000000000000000000000000000000000001234, YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 1, depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false }))
    │   │   │   └─ ← [Stop]
    │   │   ├─ [2537] MockRegistry::fetchCore() [staticcall]
    │   │   │   └─ ← [Return] MockCore: [0x5991A2dF15A8F6A256D3Ec51E99254Cd3fb576A9]
    │   │   ├─ [351336] MockCore::put(0x0000000000000000000000000000000000001234, YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 1, depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false }))
    │   │   │   ├─ [337585] MockYLD::mint(0x0000000000000000000000000000000000001234, YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 1, depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false }))
    │   │   │   │   └─ ← [Return] 1
    │   │   │   └─ ← [Return] 1
    │   │   ├─ [593] MockYieldDistributor::enableStaking(1, 999999850000000000000 [9.999e20])
    │   │   │   └─ ← [Stop]
    │   │   ├─ emit depositAsset(user: 0x0000000000000000000000000000000000001234, _tokenID: 1, _MetaData: YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 1, depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false }))
    │   │   └─ ← [Return] 1
    │   └─ ← [Return] 1
    ├─ [0] console::log("1. User deposited. NFT ID:", 1) [staticcall]
    │   └─ ← [Stop]
    ├─ [0] VM::warp(3024001 [3.024e6])
    │   └─ ← [Return]
    ├─ [0] console::log("2. Time warped to day 35 (after yield 30d, before lock 90d)") [staticcall]
    │   └─ ← [Stop]
    ├─ [7115] MockYLD::getNFTData(1) [staticcall]
    │   └─ ← [Return] YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 1, depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false })
    ├─ [0] console::log("   Lock Still Active:", "YES") [staticcall]
    │   └─ ← [Stop]
    ├─ [76969] SimpleProxy::fallback(1)
    │   ├─ [76667] STBL_LT1_Issuer::withdraw(1) [delegatecall]
    │   │   ├─ [446] MockRegistry::trustedForwarder() [staticcall]
    │   │   │   └─ ← [Return] 0x0000000000000000000000000000000000000000
    │   │   ├─ [8892] MockRegistry::fetchAssetData(1) [staticcall]
    │   │   │   └─ ← [Return] AssetDefinition({ id: 1, name: "", description: "", contractType: 0, isAggreagated: false, status: 2, cut: 0, limit: 0, token: 0x5615dEB798BB3E4dFa0139dFa1b3D433Cc23b72f, issuer: 0x03A6a84cD762D9707A21605b548aaaB891562aAb, rewardDistributor: 0xa0Cb889707d426A7A386870A03bc70d1b0697598, oracle: 0x1d1499e622D69689cdf9004d05Ec547d650Ff211, vault: 0xc7183455a4C133Ae270771860664b6B7ec320bB1, depositFees: 100, withdrawFees: 100, yieldFees: 50, insuranceFees: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6], additionalBuffer: 0x })
    │   │   ├─ [8892] MockRegistry::fetchAssetData(1) [staticcall]
    │   │   │   └─ ← [Return] AssetDefinition({ id: 1, name: "", description: "", contractType: 0, isAggreagated: false, status: 2, cut: 0, limit: 0, token: 0x5615dEB798BB3E4dFa0139dFa1b3D433Cc23b72f, issuer: 0x03A6a84cD762D9707A21605b548aaaB891562aAb, rewardDistributor: 0xa0Cb889707d426A7A386870A03bc70d1b0697598, oracle: 0x1d1499e622D69689cdf9004d05Ec547d650Ff211, vault: 0xc7183455a4C133Ae270771860664b6B7ec320bB1, depositFees: 100, withdrawFees: 100, yieldFees: 50, insuranceFees: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6], additionalBuffer: 0x })
    │   │   ├─ [2603] MockRegistry::fetchYLDToken() [staticcall]
    │   │   │   └─ ← [Return] MockYLD: [0xF62849F9A0B5Bf2913b396098F7c7019b51A820a]
    │   │   ├─ [7115] MockYLD::getNFTData(1) [staticcall]
    │   │   │   └─ ← [Return] YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 1, depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false })
    │   │   ├─ [603] MockRegistry::fetchYLDToken() [staticcall]
    │   │   │   └─ ← [Return] MockYLD: [0xF62849F9A0B5Bf2913b396098F7c7019b51A820a]
    │   │   ├─ [895] MockYLD::ownerOf(1) [staticcall]
    │   │   │   └─ ← [Return] 0x0000000000000000000000000000000000001234
    │   │   ├─ [592] MockYieldDistributor::claim(1)
    │   │   │   └─ ← [Return] 0
    │   │   ├─ [5489] MockVault::withdrawERC20(0x0000000000000000000000000000000000001234, YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 1, depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false }))
    │   │   │   └─ ← [Stop]
    │   │   ├─ [549] MockYieldDistributor::disableStaking(1, 999999850000000000000 [9.999e20])
    │   │   │   └─ ← [Stop]
    │   │   ├─ [537] MockRegistry::fetchCore() [staticcall]
    │   │   │   └─ ← [Return] MockCore: [0x5991A2dF15A8F6A256D3Ec51E99254Cd3fb576A9]
    │   │   ├─ [982] MockCore::exit(1, 0x0000000000000000000000000000000000001234, 1, 999999850000000000000 [9.999e20])
    │   │   │   └─ ← [Stop]
    │   │   ├─ emit withdrawAsset(user: 0x0000000000000000000000000000000000001234, _tokenID: 1, _MetaData: YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 1, depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false }))
    │   │   └─ ← [Stop]
    │   └─ ← [Return]
    ├─ [0] console::log(" Early withdrawal SUCCEEDED (should have failed!)") [staticcall]
    │   └─ ← [Stop]
    ├─ [0] console::log("") [staticcall]
    │   └─ ← [Stop]
    ├─ [0] VM::stopPrank()
    │   └─ ← [Return]
    ├─ [0] VM::startPrank(0x0000000000000000000000000000000000001234)
    │   └─ ← [Return]
    ├─ [424514] SimpleProxy::fallback(1000000000000000000000 [1e21])
    │   ├─ [424209] STBL_LT1_Issuer::deposit(1000000000000000000000 [1e21]) [delegatecall]
    │   │   ├─ [446] MockRegistry::trustedForwarder() [staticcall]
    │   │   │   └─ ← [Return] 0x0000000000000000000000000000000000000000
    │   │   ├─ [8892] MockRegistry::fetchAssetData(1) [staticcall]
    │   │   │   └─ ← [Return] AssetDefinition({ id: 1, name: "", description: "", contractType: 0, isAggreagated: false, status: 2, cut: 0, limit: 0, token: 0x5615dEB798BB3E4dFa0139dFa1b3D433Cc23b72f, issuer: 0x03A6a84cD762D9707A21605b548aaaB891562aAb, rewardDistributor: 0xa0Cb889707d426A7A386870A03bc70d1b0697598, oracle: 0x1d1499e622D69689cdf9004d05Ec547d650Ff211, vault: 0xc7183455a4C133Ae270771860664b6B7ec320bB1, depositFees: 100, withdrawFees: 100, yieldFees: 50, insuranceFees: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6], additionalBuffer: 0x })
    │   │   ├─ [8892] MockRegistry::fetchAssetData(1) [staticcall]
    │   │   │   └─ ← [Return] AssetDefinition({ id: 1, name: "", description: "", contractType: 0, isAggreagated: false, status: 2, cut: 0, limit: 0, token: 0x5615dEB798BB3E4dFa0139dFa1b3D433Cc23b72f, issuer: 0x03A6a84cD762D9707A21605b548aaaB891562aAb, rewardDistributor: 0xa0Cb889707d426A7A386870A03bc70d1b0697598, oracle: 0x1d1499e622D69689cdf9004d05Ec547d650Ff211, vault: 0xc7183455a4C133Ae270771860664b6B7ec320bB1, depositFees: 100, withdrawFees: 100, yieldFees: 50, insuranceFees: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6], additionalBuffer: 0x })
    │   │   ├─ [8892] MockRegistry::fetchAssetData(1) [staticcall]
    │   │   │   └─ ← [Return] AssetDefinition({ id: 1, name: "", description: "", contractType: 0, isAggreagated: false, status: 2, cut: 0, limit: 0, token: 0x5615dEB798BB3E4dFa0139dFa1b3D433Cc23b72f, issuer: 0x03A6a84cD762D9707A21605b548aaaB891562aAb, rewardDistributor: 0xa0Cb889707d426A7A386870A03bc70d1b0697598, oracle: 0x1d1499e622D69689cdf9004d05Ec547d650Ff211, vault: 0xc7183455a4C133Ae270771860664b6B7ec320bB1, depositFees: 100, withdrawFees: 100, yieldFees: 50, insuranceFees: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6], additionalBuffer: 0x })
    │   │   ├─ [555] MockUSST::decimals() [staticcall]
    │   │   │   └─ ← [Return] 18
    │   │   ├─ [454] MockOracle::getPriceDecimals() [staticcall]
    │   │   │   └─ ← [Return] 18
    │   │   ├─ [333] MockOracle::fetchPrice() [staticcall]
    │   │   │   └─ ← [Return] 1000000000000000000 [1e18]
    │   │   ├─ [333] MockOracle::fetchPrice() [staticcall]
    │   │   │   └─ ← [Return] 1000000000000000000 [1e18]
    │   │   ├─ [454] MockOracle::getPriceDecimals() [staticcall]
    │   │   │   └─ ← [Return] 18
    │   │   ├─ [5467] MockVault::depositERC20(0x0000000000000000000000000000000000001234, YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 3024001 [3.024e6], depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false }))
    │   │   │   └─ ← [Stop]
    │   │   ├─ [537] MockRegistry::fetchCore() [staticcall]
    │   │   │   └─ ← [Return] MockCore: [0x5991A2dF15A8F6A256D3Ec51E99254Cd3fb576A9]
    │   │   ├─ [340036] MockCore::put(0x0000000000000000000000000000000000001234, YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 3024001 [3.024e6], depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false }))
    │   │   │   ├─ [330785] MockYLD::mint(0x0000000000000000000000000000000000001234, YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 3024001 [3.024e6], depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false }))
    │   │   │   │   └─ ← [Return] 2
    │   │   │   └─ ← [Return] 2
    │   │   ├─ [593] MockYieldDistributor::enableStaking(2, 999999850000000000000 [9.999e20])
    │   │   │   └─ ← [Stop]
    │   │   ├─ emit depositAsset(user: 0x0000000000000000000000000000000000001234, _tokenID: 2, _MetaData: YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 3024001 [3.024e6], depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false }))
    │   │   └─ ← [Return] 2
    │   └─ ← [Return] 2
    ├─ [0] console::log("3. User made 2nd deposit. NFT ID:", 2) [staticcall]
    │   └─ ← [Stop]
    ├─ [0] VM::warp(10886401 [1.088e7])
    │   └─ ← [Return]
    ├─ [0] console::log("4. Time warped to day 91 (after lock expired)") [staticcall]
    │   └─ ← [Stop]
    ├─ [7115] MockYLD::getNFTData(2) [staticcall]
    │   └─ ← [Return] YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 3024001 [3.024e6], depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false })
    ├─ [0] console::log("Lock Expired:", "YES") [staticcall]
    │   └─ ← [Stop]
    ├─ [50814] SimpleProxy::fallback(2)
    │   ├─ [50502] STBL_LT1_Issuer::withdraw(2) [delegatecall]
    │   │   ├─ [446] MockRegistry::trustedForwarder() [staticcall]
    │   │   │   └─ ← [Return] 0x0000000000000000000000000000000000000000
    │   │   ├─ [8892] MockRegistry::fetchAssetData(1) [staticcall]
    │   │   │   └─ ← [Return] AssetDefinition({ id: 1, name: "", description: "", contractType: 0, isAggreagated: false, status: 2, cut: 0, limit: 0, token: 0x5615dEB798BB3E4dFa0139dFa1b3D433Cc23b72f, issuer: 0x03A6a84cD762D9707A21605b548aaaB891562aAb, rewardDistributor: 0xa0Cb889707d426A7A386870A03bc70d1b0697598, oracle: 0x1d1499e622D69689cdf9004d05Ec547d650Ff211, vault: 0xc7183455a4C133Ae270771860664b6B7ec320bB1, depositFees: 100, withdrawFees: 100, yieldFees: 50, insuranceFees: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6], additionalBuffer: 0x })
    │   │   ├─ [8892] MockRegistry::fetchAssetData(1) [staticcall]
    │   │   │   └─ ← [Return] AssetDefinition({ id: 1, name: "", description: "", contractType: 0, isAggreagated: false, status: 2, cut: 0, limit: 0, token: 0x5615dEB798BB3E4dFa0139dFa1b3D433Cc23b72f, issuer: 0x03A6a84cD762D9707A21605b548aaaB891562aAb, rewardDistributor: 0xa0Cb889707d426A7A386870A03bc70d1b0697598, oracle: 0x1d1499e622D69689cdf9004d05Ec547d650Ff211, vault: 0xc7183455a4C133Ae270771860664b6B7ec320bB1, depositFees: 100, withdrawFees: 100, yieldFees: 50, insuranceFees: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6], additionalBuffer: 0x })
    │   │   ├─ [603] MockRegistry::fetchYLDToken() [staticcall]
    │   │   │   └─ ← [Return] MockYLD: [0xF62849F9A0B5Bf2913b396098F7c7019b51A820a]
    │   │   ├─ [7115] MockYLD::getNFTData(2) [staticcall]
    │   │   │   └─ ← [Return] YLD_Metadata({ assetID: 1, uri: "", assetValue: 1000000000000000000000 [1e21], stableValueGross: 1000000000000000000000 [1e21], stableValueNet: 999999850000000000000 [9.999e20], depositTimestamp: 3024001 [3.024e6], depositfeeAmount: 100000000000000 [1e14], haircutAmount: 0, haircutAmountAssetValue: 0, withdrawfeeAmount: 100000000000000 [1e14], insurancefeeAmount: 50000000000000 [5e13], Fees: FeeStruct({ depositFee: 100, hairCut: 0, withdrawFee: 100, insuranceFee: 50, duration: 7776000 [7.776e6], yieldDuration: 2592000 [2.592e6] }), additionalBuffer: 0x, isDisabled: false })
    │   │   ├─ [603] MockRegistry::fetchYLDToken() [staticcall]
    │   │   │   └─ ← [Return] MockYLD: [0xF62849F9A0B5Bf2913b396098F7c7019b51A820a]
    │   │   ├─ [895] MockYLD::ownerOf(2) [staticcall]
    │   │   │   └─ ← [Return] 0x0000000000000000000000000000000000001234
    │   │   └─ ← [Revert] STBL_Asset_WithdrawDurationNotReached(1, 2)
    │   └─ ← [Revert] STBL_Asset_WithdrawDurationNotReached(1, 2)
    ├─ [0] console::log("Post-expiry withdrawal REVERTED (should have succeeded!)") [staticcall]
    │   └─ ← [Stop]
    ├─ [0] console::log("") [staticcall]
    │   └─ ← [Stop]
    ├─ [0] VM::stopPrank()
    │   └─ ← [Return]
    └─ ← [Stop]

Suite result: ok. 1 passed; 0 failed; 0 skipped; finished in 6.61ms (3.68ms CPU time)

Ran 1 test suite in 17.43ms (6.61ms CPU time): 1 tests passed, 0 failed, 0 skipped (1 total tests)
```
