// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract GuessTheSuit {
    // Suits: 0 = Clubs, 1 = Diamonds, 2 = Hearts, 3 = Spades
    enum Suit { Clubs, Diamonds, Hearts, Spades }

    // The fixed "best" suit (change this if you want another one)
    Suit private constant BEST_SUIT = Suit.Spades;

    /// @notice Guess the suit by passing a number from 0 to 3
    /// @param suitIndex 0 = Clubs, 1 = Diamonds, 2 = Hearts, 3 = Spades
    /// @return correct true if the guess matches the best suit
    function guessSuit(uint8 suitIndex) external pure returns (bool correct) {
        require(suitIndex <= uint8(Suit.Spades), "Invalid suit index");

        Suit guessed = Suit(suitIndex);
        return (guessed == BEST_SUIT);
    }
}
