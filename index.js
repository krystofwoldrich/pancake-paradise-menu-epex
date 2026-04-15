// Single file react-dom entry point:
import { createRoot } from "react-dom/client";
const root = createRoot(document.getElementById("root"));

root.render(
  <div
    style={{
      backgroundColor: "black",
      display: "flex",
      justifyContent: "center",
      alignItems: "center",
      height: "100vh",
    }}
  >
    <h1
      style={{
        fontSize: "48px",
        color: "white",
        fontFamily: "Arial, sans-serif",
      }}
    >
      Native-only
    </h1>
  </div>,
);
