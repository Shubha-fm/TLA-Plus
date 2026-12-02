------------------------- MODULE PotionCraftingGame -------------------------
EXTENDS FiniteSets

Ingredients == {"herb", "crystal", "mushroom"}
VARIABLES inventory, crafted
vars == <<inventory, crafted>>

Init ==
  /\ inventory = {}
  /\ crafted = FALSE

Collect(i) ==
  /\ i \in Ingredients \ inventory
  /\ ~crafted
  /\ inventory' = inventory \cup {i}
  /\ UNCHANGED crafted

Craft ==
  /\ ~crafted
  /\ {"herb", "crystal"} \subseteq inventory
  /\ inventory' = inventory \ {"herb", "crystal"}
  /\ crafted' = TRUE

Next == (\E i \in Ingredients : Collect(i)) \/ Craft
Spec == Init /\ [][Next]_vars

TypeOK == /\ inventory \subseteq Ingredients
          /\ crafted \in BOOLEAN
CraftConsumesIngredients ==
  crafted => ("herb" \notin inventory /\ "crystal" \notin inventory)
=============================================================================
