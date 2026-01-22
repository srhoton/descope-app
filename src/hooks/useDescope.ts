import { useState, useEffect, useCallback, useRef } from 'react';
import Descope from '@descope/web-js-sdk';
import type { AuthState, UserInfo, SessionToken } from '@/types/auth';
import { decodeJWT, isTokenExpired, getTokenExpiration } from '@/utils/jwt';

const DESCOPE_PROJECT_ID = import.meta.env.VITE_DESCOPE_PROJECT_ID || '';
const DESCOPE_BASE_URL = import.meta.env.VITE_DESCOPE_BASE_URL || 'https://api.descope.com';

/**
 * Custom hook for managing Descope authentication
 */
export function useDescope() {
  const [authState, setAuthState] = useState<AuthState>({
    isAuthenticated: false,
    isLoading: true,
    user: null,
    error: null,
  });

  const descopeRef = useRef<typeof Descope | null>(null);
  const refreshTimerRef = useRef<NodeJS.Timeout | null>(null);

  /**
   * Initialize Descope SDK
   */
  useEffect(() => {
    if (!DESCOPE_PROJECT_ID) {
      setAuthState({
        isAuthenticated: false,
        isLoading: false,
        user: null,
        error: new Error('Descope Project ID is not configured'),
      });
      return;
    }

    try {
      Descope.configure({
        projectId: DESCOPE_PROJECT_ID,
        baseUrl: DESCOPE_BASE_URL,
      });
      descopeRef.current = Descope;

      // Check for existing session
      checkSession();
    } catch (error) {
      setAuthState({
        isAuthenticated: false,
        isLoading: false,
        user: null,
        error: error instanceof Error ? error : new Error('Failed to initialize Descope'),
      });
    }

    return () => {
      if (refreshTimerRef.current) {
        clearTimeout(refreshTimerRef.current);
      }
    };
  }, []);

  /**
   * Schedule automatic token refresh before expiration
   */
  const scheduleTokenRefresh = useCallback((token: string) => {
    const expiration = getTokenExpiration(token);
    if (!expiration) {
      return;
    }

    const currentTime = Math.floor(Date.now() / 1000);
    const timeUntilExpiry = expiration - currentTime;

    // Refresh 5 minutes before expiration
    const refreshTime = Math.max(0, (timeUntilExpiry - 300) * 1000);

    if (refreshTimerRef.current) {
      clearTimeout(refreshTimerRef.current);
    }

    refreshTimerRef.current = setTimeout(() => {
      refreshSession();
    }, refreshTime);
  }, []);

  /**
   * Refresh the session token
   */
  const refreshSession = useCallback(async () => {
    try {
      const response = await Descope.refresh();

      if (response.ok && response.data?.sessionJwt) {
        const userInfo = decodeJWT(response.data.sessionJwt);
        setAuthState({
          isAuthenticated: true,
          isLoading: false,
          user: userInfo,
          error: null,
        });

        // Schedule next refresh
        scheduleTokenRefresh(response.data.sessionJwt);
      } else {
        throw new Error('Failed to refresh session');
      }
    } catch (error) {
      setAuthState({
        isAuthenticated: false,
        isLoading: false,
        user: null,
        error: error instanceof Error ? error : new Error('Session refresh failed'),
      });
    }
  }, [scheduleTokenRefresh]);

  /**
   * Check if there's an existing valid session
   */
  const checkSession = useCallback(async () => {
    try {
      const sessionToken = Descope.getSessionToken();
      const refreshToken = Descope.getRefreshToken();

      if (!sessionToken) {
        setAuthState({
          isAuthenticated: false,
          isLoading: false,
          user: null,
          error: null,
        });
        return;
      }

      // Check if token is expired
      if (isTokenExpired(sessionToken)) {
        if (refreshToken) {
          await refreshSession();
        } else {
          setAuthState({
            isAuthenticated: false,
            isLoading: false,
            user: null,
            error: null,
          });
        }
        return;
      }

      // Decode and set user info
      const userInfo = decodeJWT(sessionToken);
      setAuthState({
        isAuthenticated: true,
        isLoading: false,
        user: userInfo,
        error: null,
      });

      // Schedule token refresh
      scheduleTokenRefresh(sessionToken);
    } catch (error) {
      setAuthState({
        isAuthenticated: false,
        isLoading: false,
        user: null,
        error: error instanceof Error ? error : new Error('Session check failed'),
      });
    }
  }, [refreshSession, scheduleTokenRefresh]);

  /**
   * Sign in with magic link
   */
  const signInWithMagicLink = useCallback(async (email: string): Promise<void> => {
    if (!descopeRef.current) {
      throw new Error('Descope SDK not initialized');
    }

    setAuthState(prev => ({ ...prev, isLoading: true, error: null }));

    try {
      const response = await Descope.magicLink.signIn.email(email);

      if (response.ok && response.data?.sessionJwt) {
        const userInfo = decodeJWT(response.data.sessionJwt);
        setAuthState({
          isAuthenticated: true,
          isLoading: false,
          user: userInfo,
          error: null,
        });

        // Schedule token refresh
        scheduleTokenRefresh(response.data.sessionJwt);
      } else {
        throw new Error('Magic link sign in failed');
      }
    } catch (error) {
      setAuthState(prev => ({
        ...prev,
        isLoading: false,
        error: error instanceof Error ? error : new Error('Sign in failed'),
      }));
      throw error;
    }
  }, [scheduleTokenRefresh]);

  /**
   * Sign out the user
   */
  const signOut = useCallback(async (): Promise<void> => {
    if (!descopeRef.current) {
      return;
    }

    try {
      await Descope.logout();

      if (refreshTimerRef.current) {
        clearTimeout(refreshTimerRef.current);
        refreshTimerRef.current = null;
      }

      setAuthState({
        isAuthenticated: false,
        isLoading: false,
        user: null,
        error: null,
      });
    } catch (error) {
      setAuthState(prev => ({
        ...prev,
        error: error instanceof Error ? error : new Error('Sign out failed'),
      }));
    }
  }, []);

  return {
    ...authState,
    signInWithMagicLink,
    signOut,
    refreshSession,
  };
}
