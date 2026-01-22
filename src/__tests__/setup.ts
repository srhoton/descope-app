import { expect, afterEach } from 'vitest';
import { cleanup } from '@testing-library/react';

// Cleanup after each test
afterEach(() => {
  cleanup();
});

// Mock environment variables
process.env.VITE_DESCOPE_PROJECT_ID = 'test-project-id';
process.env.VITE_DESCOPE_BASE_URL = 'https://api.descope.com';
