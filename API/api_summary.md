A REST API lets programs communicate with a server by sending requests over HTTP. The server sends information back, often in JSON format, 
A RSET API lets programs communicate with a server by sending requests over HTTP. The server sends information back, often in JSON format, so the program can use it
## HTTP Status Codes
- 200 means the request succeeded.
- 404 means the requested resource was not found.

## jq Filter Used
`{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}`

The labels on the left become output fields. The parts on the right, such as `.public_repos`, select values from the GitHub JSON data.

`jq length API/sample_posts.json` counted 100 posts.
