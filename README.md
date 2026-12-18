# Farm Trace AI

Farm Trace AI helps Nigerian farmers diagnose crop disease from leaf photos, get treatment advice in simple language, and prove produce origin with QR traceability.

**Built on Meta Earth (ME) Network** for fast, low-cost, tamper-proof farm records.

## Live Demo
https://ameeraabaya114.github.io/Farm-Trace-AI/

## Problem
Farmers lose crops because disease is detected too late and expert advice is far away. Buyers also cannot verify where produce came from.

## Solution
1. Farmer uploads a photo of a sick leaf.
2. AI identifies the likely disease.
3. Farmer receives simple treatment steps and prevention advice.
4. Farmer records the harvest batch on Meta Earth (ME) Network using the FarmTrace smart contract.
5. Buyer scans the QR code to verify farm origin, crop, and harvest date.

## Meta Earth Integration
- Smart contract: `FarmTrace.sol`
- Each harvest batch is registered on-chain with farmer name, crop, location, and harvest date.
- Records cannot be changed after registration, so buyers can trust the origin.
- Low transaction cost on Meta Earth (ME) Network makes it practical for small farmers.

## Tech Stack
- HTML, CSS, JavaScript
- Solidity smart contract for Meta Earth (ME) Network
- GitHub Pages for hosting

## Future Plans
- Hausa, Yoruba, and Igbo language support
- Offline mode for rural areas
- SMS alerts for disease outbreaks
- Marketplace for verified produce
