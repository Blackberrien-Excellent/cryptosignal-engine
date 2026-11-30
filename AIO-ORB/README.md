# 1st 4H Opening Range Breakout (ORB) Screener

Binance USDT-M Futures screener for the **1st 4H candle of the day** (00:00 UTC - 04:00 UTC / **05:00 AM - 09:00 AM PKT**).

## Features
- **1D Price Change %**: Calculated from the day's open (00:00 UTC / 05:00 AM PKT).
- **1st 4H Candle Stats**: High, Low, Mid-point `(High + Low) / 2`.
- **Equilibrium Regime**: Current Price Above Mid (Bullish) vs Below Mid (Bearish).
- **Volume & RVOL**: Reference candle volume vs Volume SMA(40).
- **RSI (14) Regimes**:
  - `< 20`: Reversal Expected (Oversold)
  - `20 - 40`: Bearish
  - `40 - 50`: Neutral
  - `50 - 60`: Bullish Regime
  - `60 - 80`: Super Bullish
  - `81 - 100`: Exhaust Regime
- **ORB Signals**:
  - 🟢 **BULL BREAKOUT**: Price > Range High
  - 🔴 **BEAR BREAKDOWN**: Price < Range Low
  - 🟡 **INSIDE RANGE**: Inside High-Low (Upper or Lower Mid)

## How to Run
Double click `RUN_ORB_SCREENER.bat` or run:
```bash
python orb_4h_screener.py
```
Output is saved automatically to `orb_4h_screener_results.csv`.

