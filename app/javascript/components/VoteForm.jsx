import React from "react";
import { useForm } from "react-hook-form";
import axios from "axios";

const VoteForm = ({ candidates }) => {
    const { register, handleSubmit } = useForm()
    const onSubmit = (data, e) => {
        e.preventDefault();
        const token = document.querySelector('[name=csrf-token]').content; // need these to prevent CSRF token validation error
        axios.defaults.headers.common['X-CSRF-TOKEN'] = token;

        // TODO: hardcoding this here for simplicity; would normally build out a client to abstract API calls and dry up the code
        axios({
            method: 'POST',
            url: 'http://localhost:3000/candidates/' + data.candidateID + '/votes',
            withCredentials: true
        })
        .then(response => {
            console.log(response);
            location.href = response.data.redirect_link;
        })
        .catch(error => {
            console.log(error); // TODO: simply logging the error for now; might want to show some to user
        })
    }
    const onError = (errors, e) => console.log(errors, e); // maybe redundant but leaving here in case there are general form errors

    return (
        <form onSubmit={handleSubmit(onSubmit, onError)}>
            {candidates.map((candidate) => (
                <div key={candidate.id}>
                    <input type="radio" value={candidate.id} {...register("candidateID", { required: true })} />
                    {candidate.name}
                </div>
            ))}
            
            <button type="submit">Vote</button>
        </form>
    );
}

export default VoteForm;
