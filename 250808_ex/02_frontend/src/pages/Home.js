import React, { useState } from "react";
import SignupForm from "../components/SignupForm";
import LoginForm from "../components/LoginForm";
import UserList from "../components/UserList";
import Message from "../components/Message";
import useUsers from "../hooks/useUsers";

function Home() {
  const { users, loading, error, reload } = useUsers();
  const [message, setMessage] = useState("");

  return (
    <div style={{ maxWidth: 600, margin: "auto", padding: 20 }}>
      <SignupForm
        onSuccess={(msg) => {
          setMessage(msg);
          reload();
        }}
        onError={setMessage}
      />
      <LoginForm
        onSuccess={(msg) => {
          setMessage(msg);
          reload();
        }}
        onError={setMessage}
      />
      <Message message={message || error} />
      {loading ? (
        <p>로딩 중...</p>
      ) : (
        <UserList
          users={users}
          onDeleteSuccess={(msg) => {
            setMessage(msg);
            reload();
          }}
          onError={setMessage}
        />
      )}
    </div>
  );
}

export default Home;
