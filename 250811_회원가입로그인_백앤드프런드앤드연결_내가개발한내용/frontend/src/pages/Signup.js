import { useEffect, useState } from "react";
import axios from "axios";

function Signup() {
  const [userid, setUserid] = useState("");
  const [username, setUsername] = useState("");
  const [userPassword, setUserPassword] = useState("");
  const handleUserIdChange = (e) => {
    setUserid(e.target.value);
  };
  const handleUserNameChange = (e) => {
    setUsername(e.target.value);
  };
  const handleUserPasswordChange = (e) => {
    setUserPassword(e.target.value);
  };
  const handleSubmit = async (e) => {
    e.preventDefault();
    const res = await axios.post("http://localhost:8000/users", {
      userid: userid,
      username: username,
      password: userPassword,
    });
    console.log(res.data);
    console.log("제출!");
  };
  useEffect(() => {
    console.log("아이디 입력 : " + userid);
  }, [userid]);
  useEffect(() => {
    console.log("이름 입력 : " + username);
  }, [username]);
  useEffect(() => {
    console.log("패스워드 입력 : " + userPassword);
  }, [userPassword]);

  return (
    <>
      <form onSubmit={handleSubmit}>
        <h1>회원가입</h1>
        <input
          type="text"
          name="userid"
          placeholder="아이디"
          value={userid}
          onChange={handleUserIdChange}
          required
        />
        <br />
        <input
          type="text"
          name="username"
          placeholder="이름"
          value={username}
          onChange={handleUserNameChange}
          required
        />
        <br />
        <input
          type="password"
          name="password"
          placeholder="비밀번호"
          value={userPassword}
          onChange={handleUserPasswordChange}
          required
        />
        <br />
        <button type="submit">회원가입</button>
      </form>
    </>
  );
}
export default Signup;
