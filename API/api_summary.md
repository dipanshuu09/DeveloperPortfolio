# API Integration Summary

## 1. GitHub REST API

The GitHub REST API allows developers to access GitHub data
programmatically using HTTP requests.

I used the following endpoint to fetch my public GitHub profile:

https://api.github.com/users/dipanshuu09

The response was saved in github_profile.json.

## 2. JSONPlaceholder API

JSONPlaceholder is a free fake REST API used for testing.

I used this endpoint:

https://jsonplaceholder.typicode.com/posts

I fetched the first 10 sample posts and saved them in sample_posts.json.

## 3. Tools Used

- curl: Used to send HTTP requests and fetch API data.
- jq: Used to format, filter, and extract JSON data.
- JSON: Used as the data exchange format.

## 4. HTTP Status Codes

- 200: Request successful.
- 201: Resource created successfully.
- 400: Bad request.
- 401: Unauthorized.
- 404: Resource not found.
- 500: Internal server error.

## 5. What is a REST API?

A REST API allows applications to communicate over HTTP.
It commonly uses methods such as GET, POST, PUT, PATCH, and DELETE.

## 6. Conclusion

Through this task, I learned how to fetch data from public APIs
using curl, process JSON using jq, and save API responses
in JSON files.
