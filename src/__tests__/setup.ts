import { afterEach, vi } from 'vitest';
import { cleanup } from '@testing-library/react';

// Cleanup after each test
afterEach(() => {
  cleanup();
});

// Mock import.meta.env for Vite
vi.stubEnv('VITE_DESCOPE_PROJECT_ID', 'test-project-id');
vi.stubEnv('VITE_DESCOPE_BASE_URL', 'https://api.descope.com');
