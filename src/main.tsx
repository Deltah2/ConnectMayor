import React from 'react';
import { createRoot } from 'react-dom/client';
import { BrowserRouter, useNavigate } from 'react-router-dom';
import App from './App';
import './index.css';
import { AppProviders } from './providers/AppProviders';
import { ErrorBoundary } from './ErrorBoundary';

const container = document.getElementById('root');
if (!container) throw new Error('Root container not found');
createRoot(container).render(
  <React.StrictMode>
    <BrowserRouter>
      {/* RouterNavigator exposes a small helper on window for imperative navigation from non-hook modules */}
      {
        (() => {
          const RouterNavigator = () => {
            const nav = useNavigate();
            (window as any).__navigateToNext = (id: string) => nav(`/lessons/${id}`);
            return null;
          };
          return <RouterNavigator />;
        })()
      }
      <AppProviders>
        <ErrorBoundary>
          <App />
        </ErrorBoundary>
      </AppProviders>
    </BrowserRouter>
  </React.StrictMode>
);
