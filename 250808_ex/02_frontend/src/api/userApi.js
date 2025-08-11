import axios from "axios";

const api = axios.create({
  baseURL: "http://localhost:8000",
  withCredentials: true,
});

export const signup = (data) => api.post("/users", data);
export const login = (data) => api.post("/login", data);
export const fetchUsers = () => api.get("/users");
export const deleteUser = (userid) => api.delete(`/users/${userid}`);
