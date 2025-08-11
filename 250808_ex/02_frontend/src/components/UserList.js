import React from "react";
import { deleteUser } from "../api/userApi";

function UserList({ users, onDeleteSuccess, onError }) {
  const handleDelete = async (userid) => {
    if (!window.confirm(`${userid} 유저를 삭제하시겠습니까?`)) return;
    try {
      const res = await deleteUser(userid);
      onDeleteSuccess(res.data.message);
    } catch (err) {
      onError(
        err.response?.data?.message || "유저 삭제 중 오류가 발생했습니다."
      );
    }
  };

  if (users.length === 0) return <p>등록된 유저가 없습니다.</p>;

  return (
    <div>
      <h1>유저 목록</h1>
      <ul>
        {users.map(({ userid, username }) => (
          <li key={userid}>
            {userid} ({username}){" "}
            <button onClick={() => handleDelete(userid)}>삭제</button>
          </li>
        ))}
      </ul>
    </div>
  );
}

export default UserList;
