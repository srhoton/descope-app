/**
 * User information extracted from JWT token
 */
export interface UserInfo {
  email: string;
  name?: string;
  sub: string;
  iss?: string;
  exp?: number;
  iat?: number;
  [key: string]: unknown;
}

/**
 * Authentication state
 */
export interface AuthState {
  isAuthenticated: boolean;
  isLoading: boolean;
  user: UserInfo | null;
  error: Error | null;
}

/**
 * Descope session token
 */
export interface SessionToken {
  jwt: string;
  refreshJwt?: string;
  expiration: number;
}
