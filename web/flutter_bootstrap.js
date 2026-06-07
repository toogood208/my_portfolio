{{flutter_js}}
{{flutter_build_config}}

_flutter.loader.load({
  onEntrypointLoaded: async function(engineInitializer) {
    const appRunner = await engineInitializer.initializeEngine();
    
    const loader = document.getElementById('loading-container');
    if (loader) {
      // Fade out the loader by adding the fade-out class
      loader.classList.add('fade-out');
      
      // Clean up the DOM and run the app
      setTimeout(async () => {
        loader.remove();
      }, 400); // 400ms matches the transition duration in our index.html CSS
    }
    
    // Start running the app while the fade animation is completing (for zero delay)
    await appRunner.runApp();
  }
});
