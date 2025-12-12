import React from "react";

const Results = ({ candidates, message }) => {
  return (
    <div>
      <h1>{message}</h1>
      {candidates.map((candidate) => (
        <div key={candidate.id}>
          <h2>{candidate.name}</h2>
          <p>Votes: {candidate.votes_count}</p>
        </div>
      ))}
    </div>
  );
};

export default Results;
