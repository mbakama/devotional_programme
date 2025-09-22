// Composant pour la barre latérale de navigation
import { Component, EventEmitter, Output } from '@angular/core';

@Component({
  selector: 'app-sidebar',
  templateUrl: './sidebar.component.html',
  styleUrls: ['./sidebar.component.css']
})
export class SidebarComponent {
  @Output() navigate = new EventEmitter<string>();
  // Menu principal avec sous-menus
  menuItems = [
    {
      title: 'Dashboard',
      icon: '📊',
      route: '/dashboard',
      active: true
    },
    {
      title: 'Gestion Utilisateurs',
      icon: '👥',
      route: '',
      expanded: false,
      subItems: [
        { 
          title: 'Nouvel Utilisateur', 
          route: '/users/new', 
          icon: '➕' 
        },
        { 
          title: 'Registre des Utilisateurs', 
          route: '/users/list', 
          icon: '📋' 
        }
      ]
    },
    {
      title: 'Gestion Agent',
      icon: '👨‍💼',
      route: '',
      expanded: false,
      subItems: [
        { 
          title: 'Nouvel Agent', 
          route: '/agents/new', 
          icon: '➕' 
        },
        { 
          title: 'Registre des Agents', 
          route: '/agents/list', 
          icon: '📋' 
        }
      ]
    },
    {
      title: 'Gestion Catégories',
      icon: '🏷️',
      route: '',
      expanded: false,
      subItems: [
        { 
          title: 'Nouvelle Catégorie', 
          route: '/categories/new', 
          icon: '➕' 
        },
        { 
          title: 'Registre des Catégories', 
          route: '/categories/list', 
          icon: '📋' 
        },
        { 
          title: 'Nouvelle Catégorie', 
          route: '/categories/new', 
          icon: '➕' 
        }
      ]
    },
    {
      title: 'Rapports',
      icon: '📈',
      route: '/reports'
    },
    {
      title: 'Paramètres',
      icon: '⚙️',
      route: '/settings'
    },
    {
      title: 'Profil',
      icon: '👤',
      route: '/profile'
    }
  ];

  currentRoute = '/dashboard';

  // Basculer l'expansion d'un menu
  toggleMenu(item: any): void {
    if (item.subItems) {
      item.expanded = !item.expanded;
    }
  }

  // Naviguer vers une route
  navigateTo(route: string): void {
    this.currentRoute = route;
    // Marquer tous les items comme inactifs
    this.menuItems.forEach(item => {
      item.active = false;
      if (item.subItems) {
        item.subItems.forEach((subItem: any) => subItem.active = false);
      }
    });
    
    // Émettre l'événement de navigation
    let viewName = route.replace('/', '');
    if (viewName === 'dashboard') viewName = 'dashboard';
    else if (viewName === 'users/list') viewName = 'users-list';
    else if (viewName === 'users/new') viewName = 'users-new'; // Signal pour ouvrir le modal
    else if (viewName === 'agents/list') viewName = 'agents-list';
    else if (viewName === 'agents/new') viewName = 'agents-new'; // Signal pour ouvrir le modal agent
    else if (viewName === 'categories/list') viewName = 'categories-list';
    else if (viewName === 'categories/new') viewName = 'categories-new'; // Signal pour ouvrir le modal catégorie
    else if (viewName === 'reports') viewName = 'reports';
    else if (viewName === 'settings') viewName = 'settings';
    else if (viewName === 'profile') viewName = 'profile';
    
    this.navigate.emit(viewName);
  }

  // Vérifier si une route est active
  isActive(route: string | undefined): boolean {
    return route ? this.currentRoute === route : false;
  }
}