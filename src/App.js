import React from "react";
import CharacterGrid from "./components/CharacterGrid.js";
import Header from "./components/Header.js";
import HomeBanner from "./components/HomeBanner.js";
import "./App.css";
import Footer from "./components/Footer.js";
import NinjaToolsTable from "./components/NinjaToolsModal.js";

function App() {
  return (
    <div className="App">
      <div className="warning-banner">
        <p>
          WARNING: URL change starting in 2026. narutostormtools.com will become{" "}
          <a
            href="https://yeodbgt.github.io/Storm-Tools/"
            target="_blank"
            rel="noopener noreferrer"
            className="warning-link"
          >
            yeodbgt.github.io/Storm-Tools/
          </a>
          . Please update your bookmarks if you have the site saved.
        </p>
      </div>
      <Header />

      <HomeBanner />
      <div style={{ paddingTop: "0px" }}>
        {" "}
        {/* Ajustez paddingTop pour éviter que le contenu soit caché par la bannière */}
      </div>
      <CharacterGrid />
      <Footer />
    </div>
  );
}

export default App;
