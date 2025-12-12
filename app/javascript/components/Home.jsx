import React from "react";
import LoginForm from "./LoginForm";

const Home = ({ message }) => {
  return (
    <div>
      <h1>{message}</h1>
      <div><LoginForm /></div>
    </div>
  );
};

export default Home;
