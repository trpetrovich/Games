while true do
    print_endline "Welcome to Rock/Paper/Scissors! The options are 'rock', 'paper', and 'scissors' in all-lowercase. \
The options are not case-sensitive. Pick one of the three, and one will be chosen at random against you.";

    let userinput = String.lowercase_ascii (read_line ()) in
    let options = ["rock"; "paper"; "scissors"] in
    let ai_option = List.nth options (Random.int (List.length options)) in

    if not (List.mem userinput options) then begin
        print_endline ("Unrecognized option '" ^ userinput ^ "'!");
    end else begin
        let result =
            if userinput = "rock" && ai_option = "paper" then "Loss"
            else if userinput = "rock" && ai_option = "scissors" then "Win"
            else if userinput = "scissors" && ai_option = "rock" then "Loss"
            else if userinput = "scissors" && ai_option = "paper" then "Win"
            else if userinput = "paper" && ai_option = "scissors" then "Loss"
            else if userinput = "paper" && ai_option = "rock" then "Win"
            else "Tie" in
        print_endline ("The AI chose "^ai_option^", but you chose "^userinput^"! Result: "^result);
    end
done
