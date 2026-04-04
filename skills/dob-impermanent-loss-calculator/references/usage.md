Use this skill when the user wants to estimate impermanent loss for a standard 50/50 constant-product LP, compare hold vs LP results after a price move, or hand someone a small static calculator instead of a spreadsheet.

Preferred behavior:
- ask for starting capital, then a token A price move relative to token B
- accept the move either as percent change or as a final price ratio
- let the user add a manual fee or incentive offset when they already have an estimate
- report hold value, LP value before fees, LP value after fees, IL percent, and IL dollars
- explain what the comparison means in plain language instead of dropping raw math with no context

Scope note:
- assumes a 50/50 `x*y=k` pool
- assumes token B is the quote side for the dollar comparison
- does not model concentrated liquidity, compounding, rebases, or taxes
