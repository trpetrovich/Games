⍝ GNU APL
∇ Main;i;c;a;r;p
    ⎕IO ← 0
    ⎕← "Welcome to Rock/Paper/Scissors! The options are 'rock', 'paper', and 'scissors' in all-lowercase."
    ⎕← "The options are case-sensitive. Pick one of the three, and one will be chosen at random against you."
    i ← ⍞
    c ← "rock" "paper" "scissors"
    a ← ⊃ c[? 3]
        
    r ← 3 | ((3 + c⍳⊂i) - c⍳⊂a)
    p ← "Tie" "Win" "Loss"
    ⎕← "You chose ", i, " but the AI chose ", a, ". Result: ", ⊃ p[r]
    Main
∇
Main
