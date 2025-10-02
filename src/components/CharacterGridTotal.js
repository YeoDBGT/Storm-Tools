import React, { useEffect, useState } from "react";
import Modal from "./Modal.js";
import SearchBar from "./SearchBar.js";
import FilterMenu from "./FilterMenu.js";
import "../css/CharacterGrid.css";
import NinjaToolsModal from "./NinjaToolsModal.js";
import dataService from "../services/dataService.js";

const CharacterGrid = () => {
  const [characters, setCharacters] = useState([]);
  const [selectedCharacter, setSelectedCharacter] = useState(null);
  const [searchTerm, setSearchTerm] = useState("");
  const [selectedTools, setSelectedTools] = useState({
    tool1: "",
    tool2: "",
    tool3: "",
    tool4: "",
  });

  useEffect(() => {
    try {
      const charactersData = dataService.getCharacters();
      setCharacters(charactersData);
    } catch (error) {
      console.error("There was an error fetching the characters!", error);
    }
  }, []);

  const handleCharacterClick = (character) => {
    setSelectedCharacter(character);
  };

  const handleCloseModal = () => {
    setSelectedCharacter(null);
  };

  const handleToolChange = (toolId, value) => {
    setSelectedTools((prevTools) => ({
      ...prevTools,
      [`tool${toolId}`]: value,
    }));
  };

  const isCharacterHighlighted = (character) => {
    const isMatch = character.name
      .toLowerCase()
      .includes(searchTerm.toLowerCase());

    const hasToolMatch = Object.keys(selectedTools).every((toolKey) => {
      const selectedToolId = selectedTools[toolKey];
      const characterToolId = parseInt(character[`${toolKey}_id`], 10);

      return (
        !selectedToolId ||
        selectedToolId === "Select a Tool" ||
        characterToolId === parseInt(selectedToolId, 10)
      );
    });

    return isMatch && hasToolMatch;
  };

  const renderGrid = (startId, endId) => (
    <div className="grid-container">
      <div className="character-grid">
        {characters
          .filter(
            (character) => character.id >= startId && character.id <= endId
          )
          .map((character) => {
            const isHighlighted = isCharacterHighlighted(character);
            return (
              <div
                key={character.id}
                className="character-item"
                onClick={() => handleCharacterClick(character)}
                style={{
                  opacity: isHighlighted ? "1" : "0.3",
                  filter: isHighlighted ? "none" : "grayscale(100%)",
                }}
              >
                <img
                  src={`${process.env.PUBLIC_URL}/asset/characters/${character.id}.png`}
                  alt={character.name}
                />
              </div>
            );
          })}
      </div>
    </div>
  );

  return (
    <div className="CHGridAll">
      <div className="SearchAndFilter">
        <SearchBar searchTerm={searchTerm} onSearchChange={setSearchTerm} />
        <div className="NinjaToolsButton">
          <NinjaToolsModal />
        </div>
        <div className="filters">
          <FilterMenu
            className="filtermenu1"
            toolId={1}
            placeholder="Top"
            onToolChange={handleToolChange}
          />
          <FilterMenu
            className="filtermenu2"
            toolId={2}
            placeholder="Right"
            onToolChange={handleToolChange}
          />
          <FilterMenu
            className="filtermenu3"
            toolId={4}
            placeholder="Left"
            onToolChange={handleToolChange}
          />
          <FilterMenu
            className="filtermenu4"
            toolId={3}
            placeholder="Bottom"
            onToolChange={handleToolChange}
          />
        </div>
      </div>
      <div className="containerdecontainer">
        <div className="main-container">
          {renderGrid(1, 24)}
          {renderGrid(25, 45)}
          {renderGrid(46, 62)}
          {renderGrid(63, 86)}
          {renderGrid(87, 107)}
        </div>
        <div className="main-container">
          {renderGrid(108, 125)}
          {renderGrid(126, 147)}
          {renderGrid(148, 157)}
          {renderGrid(158, Infinity)}
        </div>
      </div>
      <Modal character={selectedCharacter} onClose={handleCloseModal} />
    </div>
  );
};

export default CharacterGrid;
