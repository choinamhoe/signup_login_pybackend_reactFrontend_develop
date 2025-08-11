import { useState, useEffect } from "react";
import axios from "axios";
import { jwtDecode } from "jwt-decode"; //npm install jwt-decode

function Login() {
  const [userid, setUserid] = useState("");
  const [userPassword, setUserPassword] = useState("");
  const handleUserIdChange = (e) => {
    setUserid(e.target.value);
  };
  const handleUserPasswordChange = (e) => {
    setUserPassword(e.target.value);
  };
  const haldleSubmit = async (e) => {
    e.preventDefault();
    try {
      const res = await axios.post(
        "http://localhost:8000/login",
        {
          userid: userid,
          password: userPassword,
        },
        {
          withCredentials: true,
        }
      );
      console.log(res);
      const token = res.data["token"];
      const decoded = jwtDecode(token);
      console.log(decoded);

      // console.log(res.data);
    } catch (e) {
      console.log(e);
      console.log("e.status : " + e.status);
      console.log("e.response.status : " + e.response.status);
      //   if (e.response.status == 404) {
      //     alert("로그인에 실패하셨습니다.");
      //   }
      if (e.status == 404) {
        alert("로그인에 실패하셨습니다.");
      }
    }
  };

  return (
    <>
      <form onSubmit={haldleSubmit}>
        <h1>로그인</h1>
        <input
          type="text"
          placeholder="아이디"
          value={userid}
          onChange={handleUserIdChange}
        />
        <br />
        <input
          type="password"
          placeholder="비밀번호"
          value={userPassword}
          onChange={handleUserPasswordChange}
        />
        <br />
        <button type="submit">로그인</button>
      </form>
    </>
  );
}
export default Login;
