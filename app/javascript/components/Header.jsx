import React from "react";

const Header = ({ email }) => {
  if (email) {
    var message = `signed in as ${email}`;
  }

  return (
    <div>
      <h3>VOTE.WEBSITE</h3>
      <p>{message}</p>
    </div>
  );
};

export default Header;
