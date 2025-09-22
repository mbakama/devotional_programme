// Point d'entrée de l'application Angular
import { platformBrowserDynamic } from '@angular/platform-browser-dynamic';
import { AppModule } from './app/app.module';

// Bootstrap (démarre) l'application avec le module racine
platformBrowserDynamic().bootstrapModule(AppModule)
  .catch(err => console.error(err));