// Composant racine de l'application avec navigation
import { Component, ViewChild } from '@angular/core';
import { UserListComponent } from './components/user-list/user-list.component';
import { AgentListComponent } from './components/agent-list/agent-list.component';
import { CategorieListComponent } from './components/categorie-list/categorie-list.component';

@Component({
  selector: 'app-root',
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.css']
})
export class AppComponent {
  title = 'Admin Panel - Gestion Complète';
  currentView = 'dashboard'; // Vue actuelle
  
  @ViewChild('userListRef') userListComponent!: UserListComponent;
  @ViewChild('agentListRef') agentListComponent!: AgentListComponent;
  @ViewChild('categorieListRef') categorieListComponent!: CategorieListComponent;

  // Changer de vue
  navigateTo(view: string): void {
    this.currentView = view;
    
    // Si on navigue vers "nouvel utilisateur", ouvrir le modal
    if (view === 'users-new') {
      this.currentView = 'users-list';
      // Attendre que le composant soit rendu avant d'ouvrir le modal
      setTimeout(() => {
        if (this.userListComponent) {
          this.userListComponent.openCreateModal();
        }
      }, 100);
    }
    
    // Si on navigue vers "nouvel agent", ouvrir le modal
    if (view === 'agents-new') {
      this.currentView = 'agents-list';
      // Attendre que le composant soit rendu avant d'ouvrir le modal
      setTimeout(() => {
        if (this.agentListComponent) {
          this.agentListComponent.openNewAgentModal();
        }
      }, 100);
    }
    
    // Si on navigue vers "nouvelle catégorie", ouvrir le modal
    if (view === 'categories-new') {
      this.currentView = 'categories-list';
      // Attendre que le composant soit rendu avant d'ouvrir le modal
      setTimeout(() => {
        if (this.categorieListComponent) {
          this.categorieListComponent.openNewCategorieModal();
        }
      }, 100);
    }
  }
}