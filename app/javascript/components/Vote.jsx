import React from "react";
import VoteForm from "./VoteForm";
import AddCandidateForm from "./AddCandidateForm";

const Vote = ({ candidates, message }) => {
  return (
    <div>
      <h1>{message}</h1>
      <div><VoteForm candidates={candidates} /></div>
      <div><AddCandidateForm/></div>
    </div>
  );
};

export default Vote;
