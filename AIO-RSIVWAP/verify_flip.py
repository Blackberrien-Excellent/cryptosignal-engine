import asyncio, aiohttp, pandas as pd, numpy as np

TF = '15m'; RSI_N = 14; VWAP_N = 32
FAPI = 'https://fapi.binance.com'
TEST_SYMS = [
    'BTCUSDT','ETHUSDT','SOLUSDT','BNBUSDT','XRPUSDT',
    'DOGEUSDT','ADAUSDT','1000LUNCUSDT','1000PEPEUSDT','1000FLOKIUSDT'
]

def calc_rsi(c):
    d=c.diff(); g=d.clip(lower=0); l=-d.clip(upper=0)
    ag=g.ewm(alpha=1/RSI_N,min_periods=RSI_N,adjust=False).mean()
    al=l.ewm(alpha=1/RSI_N,min_periods=RSI_N,adjust=False).mean()
    return 100-100/(1+ag/al)

def calc_vwap(df):
    hl2=(df['high']+df['low'])/2
    return (hl2*df['vol']).rolling(VWAP_N).sum()/df['vol'].rolling(VWAP_N).sum()

async def fetch(sess, sym):
    async with sess.get(f'{FAPI}/fapi/v1/klines',
        params={'symbol':sym,'interval':TF,'limit':500},
        timeout=aiohttp.ClientTimeout(total=15)) as r:
        raw = await r.json()
    df = pd.DataFrame(raw, columns=['ts','open','high','low','close','vol','cts','qvol','trades','tbb','tbq','ign'])
    for c in ('open','high','low','close','vol'):
        df[c] = df[c].astype(float)
    return df

async def main():
    async with aiohttp.ClientSession() as sess:
        for sym in TEST_SYMS:
            df = await fetch(sess, sym)
            cdf = df.iloc[:-1].reset_index(drop=True)
            rsi = calc_rsi(cdf['close'])
            vw  = calc_vwap(cdf)
            last_c = cdf['close'].iloc[-1]
            last_v = vw.iloc[-1]
            last_r = rsi.iloc[-1]

            # Persistent flip state
            if last_c >= last_v and last_r >= 50:
                st = 'BUY'
            elif last_c < last_v and last_r < 50:
                st = 'SELL'
            else:
                # Fallback: price side dominates
                st = 'BUY' if last_c >= last_v else 'SELL'

            streak = 0
            for i in range(len(cdf)-1, -1, -1):
                v = vw.iloc[i]; rv = rsi.iloc[i]; c = cdf['close'].iloc[i]
                if np.isnan(v) or np.isnan(rv): break
                ok = (c >= v and rv >= 50) if st == 'BUY' else (c < v and rv < 50)
                if ok:
                    streak += 1
                else:
                    break

            curr_rsi = calc_rsi(df['close']).iloc[-1]
            print(f"{sym:16s} -> {st:4s}  streak={streak:4d}b  sig_rsi={last_r:.1f}  curr_rsi={curr_rsi:.1f}  price={last_c:.6f}  vwap={last_v:.6f}")

asyncio.run(main())
