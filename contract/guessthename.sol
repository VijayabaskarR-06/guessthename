// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract GuessTheSuit {
    
    enum Suit { Clubs, Diamonds, Hearts, Spades }

   
    Suit private constant BEST_SUIT = Suit.Spades;

  
    function guessSuit(uint8 suitIndex) external pure returns (bool correct) {
        require(suitIndex <= uint8(Suit.Spades), "Invalid suit index");

        Suit guessed = Suit(suitIndex);
        return (guessed == BEST_SUIT);
    }
}
