import { useState } from 'react';
import { Hero } from './components/Hero';
import { Navigation } from './components/Navigation';
import { BackgroundSelector } from './components/BackgroundSelector';
import { RequestForm } from './components/RequestForm';
import { RequestList } from './components/RequestList';

function App() {
  const [refreshKey, setRefreshKey] = useState(0);
  const [showBackgroundSelector, setShowBackgroundSelector] = useState(false);
  const [backgroundImage, setBackgroundImage] = useState(
    'https://images.pexels.com/photos/1089440/pexels-photo-1089440.jpeg?auto=compress&cs=tinysrgb&w=1920'
  );

  const handleRequestSuccess = () => {
    setRefreshKey(prev => prev + 1);
  };

  const handleBackgroundSelect = (url: string) => {
    setBackgroundImage(url);
  };

  return (
    <div className="min-h-screen relative">
      <div
        className="fixed inset-0 z-0 bg-cover bg-center bg-no-repeat"
        style={{
          backgroundImage: `url(${backgroundImage})`,
        }}
      >
        <div className="absolute inset-0 bg-gradient-to-b from-slate-900/70 via-slate-900/50 to-slate-900/70" />
      </div>

      <div className="relative z-10">
        <Navigation onBackgroundChange={() => setShowBackgroundSelector(true)} />

        <Hero />

        <div className="container mx-auto px-4 py-16">
          <div id="request-form" className="max-w-5xl mx-auto mb-16 scroll-mt-24">
            <RequestForm onSuccess={handleRequestSuccess} />
          </div>

          <div id="catalog" className="max-w-5xl mx-auto scroll-mt-24">
            <RequestList key={refreshKey} />
          </div>
        </div>

        <footer className="relative z-10 bg-slate-900/80 backdrop-blur-xl border-t border-white/10 py-8 mt-16">
          <div className="container mx-auto px-4 text-center text-slate-400">
            <p>&copy; 2025 Laptop Request Catalog. All rights reserved.</p>
          </div>
        </footer>
      </div>

      <BackgroundSelector
        isOpen={showBackgroundSelector}
        onClose={() => setShowBackgroundSelector(false)}
        onSelect={handleBackgroundSelect}
        currentBackground={backgroundImage}
      />
    </div>
  );
}

export default App;
