import React, { useState } from "react";
import { login } from "../api/userApi";

function LoginForm({ onSuccess, onError }) {
  const [form, setForm] = useState({ userid: "", password: "" });

  const handleChange = (e) => {
    setForm({ ...form, [e.target.name]: e.target.value });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    try {
      const res = await login(form);
      onSuccess(res.data.message);
      setForm({ userid: "", password: "" });
    } catch (err) {
      onError(err.response?.data?.message || "로그인 중 오류가 발생했습니다.");
    }
  };

  return (
    <form onSubmit={handleSubmit}>
      <h1>로그인</h1>
      <input
        type="text"
        name="userid"
        placeholder="아이디"
        value={form.userid}
        onChange={handleChange}
        required
      />
      <br />
      <input
        type="password"
        name="password"
        placeholder="비밀번호"
        value={form.password}
        onChange={handleChange}
        required
      />
      <br />
      <button type="submit">로그인</button>
    </form>
  );
}

export default LoginForm;
