Impermanent Loss Calculator formula scope

Inputs:
- starting capital `C`
- final price ratio `r`, where `r = final_price / starting_price` for token A relative to token B
- optional fee or incentive income offset `F`

Assumptions:
- the LP starts as a 50/50 deposit by value
- the pool is a constant-product AMM with no custom weighting
- token B is the quote side for the value comparison
- fees are entered manually after the LP value is calculated

Core outputs:
- hold value: `C * (1 + r) / 2`
- LP value before fees: `C * sqrt(r)`
- LP value after fees: `C * sqrt(r) + F`
- impermanent loss percent vs hold: `1 - (2 * sqrt(r) / (1 + r))`
- impermanent loss dollars vs hold: `hold_value - lp_value_before_fees`

Interpretation:
- IL is zero when `r = 1`
- IL grows as the price ratio moves farther away from `1`
- fees can offset IL, but the calculator keeps that offset explicit instead of assuming it
