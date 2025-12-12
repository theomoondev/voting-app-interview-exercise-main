import React from "react";
import { useForm } from "react-hook-form";
import axios from "axios";

const LoginForm = () => {
    const { register, handleSubmit } = useForm()
    const onSubmit = (data, e) => {
        e.preventDefault();
        const token = document.querySelector('[name=csrf-token]').content; // need these to prevent CSRF token validation error
        axios.defaults.headers.common['X-CSRF-TOKEN'] = token;

        // TODO: hardcoding this here for simplicity; would normally build out a client to abstract API calls and dry up the code
        axios({
            method: 'POST',
            url: 'http://localhost:3000/user/login',
            data: { email: data.Email, zip_code: data["Zip code"] }, // password intentionally omitted
            withCredentials: true // need for storing session
        })
        .then(response => {
            console.log(response);
            location.href = response.data.redirect_link; // redirect to voting page
        })
        .catch(error => {
            console.log(error); // TODO: simply logging the error for now; might want to show some to user
        })
    }
    const onError = (errors, e) => console.log(errors, e); // maybe redundant but leaving here in case there are general form errors

    return (
        <form onSubmit={handleSubmit(onSubmit, onError)}>
            <label>Email
                <input type="email" {...register("Email", { required: true })} />
            </label>
            <label>Password
                <input type="password" {...register("Password", { required: true })} />
            </label>
            <label>Zip code
                <input type="number" {...register("Zip code", { required: true })} />
            </label>

            <button type="submit">Sign in</button>
        </form>
    );
}

export default LoginForm;
