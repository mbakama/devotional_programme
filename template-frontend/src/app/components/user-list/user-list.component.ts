// Composant pour afficher la liste des utilisateurs
import { Component, OnInit } from '@angular/core';
import { User } from '../../models/user.model';
import { UserService } from '../../services/user.service';

@Component({
  selector: 'app-user-list',
  templateUrl: './user-list.component.html',
  styleUrls: ['./user-list.component.css']
})
export class UserListComponent implements OnInit {
  users: User[] = [];
  filteredUsers: User[] = [];
  searchTerm = '';
  sortField = 'nom';
  sortDirection: 'asc' | 'desc' = 'asc';

  // Modal state
  isModalOpen = false;
  modalMode: 'create' | 'edit' = 'create';
  selectedUser: User | null = null;

  // Dropdown state
  openDropdownId: number | null = null;

  // Pagination
  currentPage = 1;
  itemsPerPage = 10;
  totalPages = 1;

  constructor(private userService: UserService) {

  }

  ngOnInit(): void {
    this.loadUsers();

    this.getUsers()

    // Fermer le dropdown quand on clique ailleurs
    document.addEventListener('click', (event) => {
      const target = event.target as HTMLElement;
      if (!target.closest('.dropdown')) {
        this.openDropdownId = null;
      }
    });
  }

  // Charger les utilisateurs
  loadUsers(): void {
    this.userService.getUsers().subscribe(users => {
      this.users = users;
      this.applyFilters();
    });
  }

  // Appliquer les filtres et le tri
  applyFilters(): void {
    let filtered = [...this.users];

    // Filtrage par recherche
    if (this.searchTerm) {
      filtered = filtered.filter(user =>
        user.nom.toLowerCase().includes(this.searchTerm.toLowerCase()) ||
        user.email.toLowerCase().includes(this.searchTerm.toLowerCase())
      );
    }

    // Tri
    filtered.sort((a, b) => {
      let aValue = a[this.sortField as keyof User];
      let bValue = b[this.sortField as keyof User];

      // Gérer les valeurs undefined
      if (aValue === undefined) aValue = '';
      if (bValue === undefined) bValue = '';

      if (typeof aValue === 'string') {
        aValue = aValue.toLowerCase();
        bValue = (bValue as string).toLowerCase();
      }

      if (aValue < bValue) {
        return this.sortDirection === 'asc' ? -1 : 1;
      }
      if (aValue > bValue) {
        return this.sortDirection === 'asc' ? 1 : -1;
      }
      return 0;
    });

    this.filteredUsers = filtered;
    this.calculatePagination();
  }

  // Calculer la pagination
  calculatePagination(): void {
    this.totalPages = Math.ceil(this.filteredUsers.length / this.itemsPerPage);
    if (this.currentPage > this.totalPages) {
      this.currentPage = 1;
    }
  }

  // Obtenir les utilisateurs de la page courante
  getPaginatedUsers(): User[] {
    const startIndex = (this.currentPage - 1) * this.itemsPerPage;
    const endIndex = startIndex + this.itemsPerPage;
    return this.filteredUsers.slice(startIndex, endIndex);
  }

  // Changer de page
  changePage(page: number): void {
    if (page >= 1 && page <= this.totalPages) {
      this.currentPage = page;
    }
  }

  // Trier par colonne
  sortBy(field: string): void {
    if (this.sortField === field) {
      this.sortDirection = this.sortDirection === 'asc' ? 'desc' : 'asc';
    } else {
      this.sortField = field;
      this.sortDirection = 'asc';
    }
    this.applyFilters();
  }

  // Rechercher
  onSearch(): void {
    this.currentPage = 1;
    this.applyFilters();
  }

  // Ouvrir le modal pour créer un utilisateur
  openCreateModal(): void {
    this.modalMode = 'create';
    this.selectedUser = null;
    this.isModalOpen = true;
  }

  // Ouvrir le modal pour modifier un utilisateur
  openEditModal(user: User): void {
    this.modalMode = 'edit';
    this.selectedUser = user;
    this.isModalOpen = true;
  }

  // Fermer le modal
  closeModal(): void {
    this.isModalOpen = false;
    this.selectedUser = null;
  }

  // Sauvegarder un utilisateur
  saveUser(userData: any): void {
    if (this.modalMode === 'create') {
      this.userService.addUser(userData);
    } else if (this.selectedUser) {
      this.userService.updateUser({ ...userData, id: this.selectedUser.id });
    }
    this.loadUsers();
  }

  // Supprimer un utilisateur
  deleteUser(user: User): void {
    if (confirm(`Êtes-vous sûr de vouloir supprimer ${user.nom} ?`)) {
      this.userService.deleteUser(user.id);
      this.loadUsers();
    }
  }

  // Obtenir les numéros de pages pour la pagination
  getPageNumbers(): number[] {
    const pages = [];
    const maxVisible = 5;
    let start = Math.max(1, this.currentPage - Math.floor(maxVisible / 2));
    let end = Math.min(this.totalPages, start + maxVisible - 1);

    if (end - start + 1 < maxVisible) {
      start = Math.max(1, end - maxVisible + 1);
    }

    for (let i = start; i <= end; i++) {
      pages.push(i);
    }
    return pages;
  }

  // Fonction de tracking pour optimiser les performances de *ngFor
  trackByUserId(index: number, user: User): number {
    return user.id;
  }

  // Gérer l'ouverture/fermeture du dropdown
  toggleDropdown(userId: number): void {
    this.openDropdownId = this.openDropdownId === userId ? null : userId;
  }

  // Fermer le dropdown
  closeDropdown(): void {
    this.openDropdownId = null;
  }

  getUsers() {
    this.userService.getUtilisateurs().subscribe((res) => {
      console.log("list de post", res)
    })
  }

  getAgent() {
    
  }


}