# AWS Serverless WebSocket Chat

A real-time group chat application built entirely on AWS serverless services.
Messages are delivered instantly to every connected user through WebSockets —
no servers to manage, and it scales automatically with the number of connections.

**Live demo:** http://darshan-websocket-chat-518270655609.s3-website-ap-southeast-2.amazonaws.com
(open it in two tabs, or share the link, to chat in real time)

**WebSocket endpoint:** `wss://waw2chkey6.execute-api.ap-southeast-2.amazonaws.com/production/`

## Architecture

```
Browser (S3-hosted GUI)
   │  WebSocket (wss://)
   ▼
Amazon API Gateway — WebSocket API (stage: production)
   │  routes: $connect · $disconnect · $default · sendmessage
   ▼
AWS Lambda (Node.js 20.x) — 4 handler functions
   │  reads/writes connection IDs
   ▼
Amazon DynamoDB — connections table
```

| Component | Service | Purpose |
|---|---|---|
| Frontend GUI | Amazon S3 (static website hosting) | WhatsApp-style chat interface, auto-connect |
| Real-time API | Amazon API Gateway (WebSocket) | Persistent two-way connections, route selection via `$request.body.action` |
| Backend logic | AWS Lambda × 4 | Connect, disconnect, send-message, and default handlers |
| Connection store | Amazon DynamoDB | Tracks active connection IDs so messages can be fanned out |
| Infrastructure as Code | AWS CloudFormation | Whole backend defined in `template.yaml` |
| Permissions | AWS IAM | Least-privilege roles per Lambda (DynamoDB access, `execute-api:ManageConnections`) |

Region: **ap-southeast-2 (Asia Pacific — Sydney)**

## How a message travels

1. User opens the S3-hosted page → browser opens a WebSocket to API Gateway.
2. `$connect` route → Connect Lambda stores the `connectionId` in DynamoDB.
3. User sends a message → `sendmessage` route → SendMessage Lambda scans the
   DynamoDB table for all connection IDs.
4. Lambda pushes the message to every other connection using the API Gateway
   Management API (`PostToConnection`).
5. User closes the tab → `$disconnect` route → Disconnect Lambda deletes the
   connection ID from DynamoDB.

## Repository contents

- `template.yaml` — CloudFormation template (DynamoDB table, 4 Lambda
  functions with inline code, IAM roles and policies)
- `frontend/index.html` — chat GUI (single file, no build step)

## Deploy it yourself

1. **Backend:** AWS Console → CloudFormation → Create stack → upload
   `template.yaml` → acknowledge IAM resource creation → create.
2. **WebSocket API:** API Gateway → Create API → WebSocket API, route
   selection expression `$request.body.action`. Add routes `$connect`,
   `$disconnect`, `$default`, `sendmessage`, each integrated with the matching
   Lambda function from the stack. Deploy to a stage named `production`.
3. **Frontend:** create an S3 bucket, enable static website hosting, upload
   `frontend/index.html` (update the `WS_URL` in it to your API's WebSocket
   URL first), and add a public-read bucket policy.

## Test with wscat

```bash
npm install -g wscat
wscat -c wss://waw2chkey6.execute-api.ap-southeast-2.amazonaws.com/production/
> {"action":"sendmessage","message":"Hello everyone"}
```

Open a second terminal/tab to see the message arrive in real time.

## Skills demonstrated

AWS Lambda · API Gateway WebSockets · DynamoDB · S3 static hosting ·
CloudFormation (IaC) · IAM least-privilege policies · Node.js · real-time systems

---

Built by **Darshan Deore** — Cloud & DevOps engineer.
Portfolio: https://github.com/darrshandeore143-gif/darsh-123-portfolio
