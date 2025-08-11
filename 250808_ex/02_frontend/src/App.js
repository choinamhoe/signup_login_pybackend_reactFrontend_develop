import React from "react";
import { BrowserRouter as Router, Routes, Route } from "react-router-dom";
import Home from "./pages/Home";

function App() {
  return (
    <Router>
      <Routes>
        <Route path="/" element={<Home />} />
        {/* 나중에 페이지 추가 시 여기 Route 추가 */}
      </Routes>
    </Router>
  );
}

export default App;
