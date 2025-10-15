// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @title InteractionLogger
/// @notice Logs on-chain interactions with timestamps. No imports, no constructor, the main logging function takes no inputs.
contract InteractionLogger {
    /// @dev Simple interaction record
    struct Interaction {
        uint256 id;
        address user;
        uint256 timestamp;
    }

    /// @notice All recorded interactions (index = id)
    Interaction[] public interactions;

    /// @notice Emitted when someone logs an interaction
    event InteractionLogged(uint256 indexed id, address indexed user, uint256 timestamp);

    /// @notice Log an interaction. Caller provides no input fields — the contract records msg.sender and block.timestamp.
    /// @dev Creates a new Interaction, appends to storage array, emits event.
    function logInteraction() external {
        uint256 id = interactions.length;
        Interaction memory it = Interaction({
            id: id,
            user: msg.sender,
            timestamp: block.timestamp
        });

        interactions.push(it);

        emit InteractionLogged(id, msg.sender, block.timestamp);
    }

    /// @notice Returns how many interactions have been logged.
    function interactionCount() external view returns (uint256) {
        return interactions.length;
    }

    /// @notice Get a single interaction by id.
    /// @param id Index of the interaction (0-based).
    /// @return user Address who logged the interaction.
    /// @return timestamp Unix timestamp when it was logged.
    function getInteraction(uint256 id) external view returns (address user, uint256 timestamp) {
        require(id < interactions.length, "Invalid id");
        Interaction storage it = interactions[id];
        return (it.user, it.timestamp);
    }

    /// @notice Helper: get the latest interaction (if any).
    /// @return id Index of latest interaction.
    /// @return user Address who logged the latest interaction.
    /// @return timestamp When it was logged.
    function getLatestInteraction() external view returns (uint256 id, address user, uint256 timestamp) {
        uint256 len = interactions.length;
        require(len > 0, "No interactions");
        Interaction storage it = interactions[len - 1];
        return (it.id, it.user, it.timestamp);
    }

    // Accept ETH (optional) so contract can receive funds if ever needed.
    receive() external payable {}
    fallback() external payable {}
}
