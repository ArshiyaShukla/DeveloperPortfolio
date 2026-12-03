
# API Summary

## 1. What is a REST API?

A REST API allows different applications to communicate with each other over the internet using HTTP requests. It allows a client to request or send data to a server through specific URLs and methods.

## 2. HTTP Status Codes

- **200 OK:** The request was successful, and the server returned the requested data.
- **404 Not Found:** The requested resource or URL could not be found on the server.

## 3. jq Filter Used

The following jq filter was used to extract selected information from the GitHub profile JSON:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

### Explanation

- `{ }` creates a new JSON object.
- `name:.name` extracts the user's name.
- `repos:.public_repos` extracts the number of public repositories.
- `followers:.followers` extracts the follower count.
- `joined:.created_at` extracts the account creation date.
