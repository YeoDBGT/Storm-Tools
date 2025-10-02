// Service pour gérer les données locales depuis le fichier JSON
import stormtoolsData from "../u725224633_stormtools.json";

class DataService {
  constructor() {
    this.data = stormtoolsData;
    this.characters = null;
    this.tools = null;
    this.initializeData();
  }

  initializeData() {
    // Extraire les données des personnages et des outils depuis le JSON
    const charactersTable = this.data.find(
      (item) => item.type === "table" && item.name === "characters"
    );
    const toolsTable = this.data.find(
      (item) => item.type === "table" && item.name === "tools"
    );

    if (charactersTable && charactersTable.data) {
      this.characters = charactersTable.data;
    }

    if (toolsTable && toolsTable.data) {
      this.tools = toolsTable.data;
    }
  }

  // Méthode pour récupérer tous les personnages avec leurs outils
  getCharacters() {
    if (!this.characters || !this.tools) {
      return [];
    }

    return this.characters.map((character) => {
      // Créer un objet personnage avec les informations des outils
      const characterWithTools = {
        id: character.id,
        name: character.name,
        undername: character.undername,
        tool1_id: character.tool_1,
        tool2_id: character.tool_2,
        tool3_id: character.tool_3,
        tool4_id: character.tool_4,
        tool5_id: character.tool_5,
        tool6_id: character.tool_6,
        tool7_id: character.tool_7,
        tool8_id: character.tool_8,
      };

      // Ajouter les détails des outils si disponibles
      for (let i = 1; i <= 8; i++) {
        const toolId = character[`tool_${i}`];
        if (toolId) {
          const tool = this.tools.find((t) => t.id === toolId);
          if (tool) {
            characterWithTools[`tool${i}_name`] = tool.name;
            characterWithTools[`tool${i}_effect`] = tool.effect;
            characterWithTools[`tool${i}_cooldown`] = tool.cooldown;
          }
        }
      }

      return characterWithTools;
    });
  }

  // Méthode pour récupérer tous les outils
  getTools() {
    return this.tools || [];
  }

  // Méthode pour récupérer un personnage par ID
  getCharacterById(id) {
    const characters = this.getCharacters();
    return characters.find((character) => character.id === id);
  }

  // Méthode pour récupérer un outil par ID
  getToolById(id) {
    return this.tools.find((tool) => tool.id === id);
  }
}

// Créer une instance singleton
const dataService = new DataService();

export default dataService;
