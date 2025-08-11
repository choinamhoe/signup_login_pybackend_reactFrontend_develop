import React from "react";

function Message({ message }) {
  if (!message) return null;
  return <p style={{ color: "blue" }}>{message}</p>;
}

export default Message;
