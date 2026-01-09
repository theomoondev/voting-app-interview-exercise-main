import React from "react";

const Results = ({ candidates, message }) => {
  return (
    <div>
      <h1>{message}</h1>
      {candidates.length === 0 && <p>No votes have been cast yet.</p>}
      {candidates.length > 0 &&
      candidates.map((candidate) => (
        <div key={candidate[0].id}>
          <h2>{candidate[0].name}</h2>
          <p>Votes: {candidate[1]}</p>
        </div>
      ))} 
    </div>
  );
};

export default Results;
