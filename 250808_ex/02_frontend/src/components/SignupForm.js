import React, { useState } from "react";
import { signup } from "../api/userApi";

function SignupForm({ onSuccess, onError }) {
  const [form, setForm] = useState({ userid: "", username: "", password: "" });

  const handleChange = (e) => {
    setForm({ ...form, [e.target.name]: e.target.value });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    try {
      const res = await signup(form);
      onSuccess(res.data.message);
      setForm({ userid: "", username: "", password: "" });
    } catch (err) {
      onError(
        err.response?.data?.message || "회원가입 중 오류가 발생했습니다."
      );
    }
  };

  return (
    <form onSubmit={handleSubmit}>
      <h1>회원가입</h1>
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
        type="text"
        name="username"
        placeholder="이름"
        value={form.username}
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
      <button type="submit">회원가입</button>
    </form>
  );
}

export default SignupForm;
