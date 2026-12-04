----------------------- MODULE MarketplaceItemTrade -----------------------
EXTENDS Naturals

Price == 2
VARIABLES buyerCoins, sellerCoins, itemOwner, sold
vars == <<buyerCoins, sellerCoins, itemOwner, sold>>

Init ==
  /\ buyerCoins = 3
  /\ sellerCoins = 1
  /\ itemOwner = "seller"
  /\ sold = FALSE

Purchase ==
  /\ ~sold
  /\ itemOwner = "seller"
  /\ buyerCoins >= Price
  /\ buyerCoins' = buyerCoins - Price
  /\ sellerCoins' = sellerCoins + Price
  /\ itemOwner' = "buyer"
  /\ sold' = TRUE

Next == Purchase
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ buyerCoins \in 0..4
  /\ sellerCoins \in 0..4
  /\ itemOwner \in {"buyer", "seller"}
  /\ sold \in BOOLEAN

CoinConservation == buyerCoins + sellerCoins = 4
SoldMeansBuyerOwns == sold <=> itemOwner = "buyer"
=============================================================================
