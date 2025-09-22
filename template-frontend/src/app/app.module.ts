// Module racine de l'application Angular
import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { FormsModule } from '@angular/forms'; // Pour les formulaires template-driven
import { HttpClientModule } from '@angular/common/http';
import { AppComponent } from './app.component';
import { UserService } from './services/user.service';
import { AgentService } from './services/agent.service';
import { CategorieService } from './services/categorie.service';

// Composants
import { ComponentModule } from './components/component.module';

@NgModule({
  declarations: [
    // AppComponent,
    // SidebarComponent,
    // DashboardComponent,
    // UserListComponent,
    // UserModalComponent,
    // AgentListComponent,
    // AgentModalComponent,
    // CategorieListComponent,
    // CategorieModalComponent
  ],
  imports: [
    BrowserModule, // Module pour exécuter dans le navigateur
    FormsModule,    // Module pour les formulaires (ngModel, etc.)
    HttpClientModule,
    ComponentModule
  ],
  providers: [
    UserService, // Services injectables
    AgentService,
    CategorieService
  ],
  bootstrap: [AppComponent] // Composant à démarrer au lancement
})
export class AppModule { }