# Descope Authentication App

A React application with Descope authentication using Magic Link flow, hosted on AWS infrastructure.

## Features

- Magic Link authentication via Descope
- Automatic JWT token refresh
- User profile display with JWT claims
- Secure session management
- Modern React with TypeScript
- Tailwind CSS for styling
- Vite for fast development and building

## Prerequisites

- Node.js 18+ and npm
- AWS CLI configured with credentials
- Terraform 1.0+ (for infrastructure deployment)

## Environment Setup

1. Copy the example environment file:
   ```bash
   cp .env.example .env
   ```

2. The `.env` file should contain:
   ```
   VITE_DESCOPE_PROJECT_ID=P38a668rJn8AUs65nESCiJqendj6
   VITE_DESCOPE_BASE_URL=https://api.descope.com
   ```

## Development

1. Install dependencies:
   ```bash
   npm install
   ```

2. Start the development server:
   ```bash
   npm run dev
   ```

   The app will be available at `http://localhost:3000`

3. Run tests:
   ```bash
   npm test
   ```

4. Run linting:
   ```bash
   npm run lint
   ```

## Building for Production

Build the application:
```bash
npm run build
```

The built files will be in the `dist/` directory.

## Infrastructure Deployment

The application is deployed to AWS with the following components:
- S3 bucket for static hosting
- CloudFront distribution for HTTPS
- ACM certificate for SSL/TLS
- Route 53 DNS records

See `terraform/README.md` for deployment instructions.

## Project Structure

```
src/
├── components/       # React components
│   ├── LoginForm.tsx
│   └── UserProfile.tsx
├── contexts/        # React contexts
│   └── AuthContext.tsx
├── hooks/           # Custom React hooks
│   └── useDescope.ts
├── types/           # TypeScript type definitions
│   └── auth.ts
├── utils/           # Utility functions
│   └── jwt.ts
├── styles/          # Global styles
│   └── index.css
├── __tests__/       # Test files
│   └── setup.ts
├── App.tsx          # Main app component
└── main.tsx         # Application entry point
```

## Authentication Flow

1. User enters their email address
2. Magic link is sent to the email
3. User clicks the link to authenticate
4. JWT token is stored and automatically refreshed
5. User information is displayed from JWT claims
6. User can sign out at any time

## Technology Stack

- React 18
- TypeScript
- Vite
- Tailwind CSS
- Descope Web JS SDK
- Vitest for testing
- ESLint for code quality

## License

Proprietary
