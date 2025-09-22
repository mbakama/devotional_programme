import { Component, OnInit, ViewChild } from '@angular/core';
import { Categorie } from '../../models/categorie.model';
import { CategorieService } from '../../services/categorie.service';
import { CategorieModalComponent } from '../categorie-modal/categorie-modal.component';

/**
 * Composant pour afficher et gérer la liste des catégories d'entreprise
 * Ce composant gère l'affichage, la recherche, le tri et la pagination des catégories
 */
@Component({
  selector: 'app-categorie-list', // Nom du sélecteur HTML pour utiliser ce composant
  templateUrl: './categorie-list.component.html', // Fichier template HTML
  styleUrls: ['./categorie-list.component.css'] // Fichier de styles CSS
})
export class CategorieListComponent implements OnInit {
  // @ViewChild : Référence vers un composant enfant (la modal)
  @ViewChild(CategorieModalComponent) categorieModal!: CategorieModalComponent;

  // Propriétés pour gérer les données des catégories
  categories: Categorie[] = []; // Liste complète des catégories
  filteredCategories: Categorie[] = []; // Liste filtrée après recherche/tri
  searchTerm = ''; // Terme de recherche saisi par l'utilisateur
  isModalVisible = false; // Contrôle la visibilité de la modal
  selectedCategorie: Categorie | null = null; // Catégorie sélectionnée pour modification
  
  // Propriétés pour la pagination
  currentPage = 1; // Page actuelle
  itemsPerPage = 10; // Nombre d'éléments par page
  totalPages = 0; // Nombre total de pages

  // Propriétés pour le tri des colonnes
  sortField = ''; // Champ sur lequel trier
  sortDirection: 'asc' | 'desc' = 'asc'; // Direction du tri (ascendant/descendant)

  // Propriétés pour le menu dropdown des actions
  activeDropdown: number | null = null; // ID de la catégorie dont le dropdown est ouvert

  // Injection du service CategorieService pour les opérations CRUD
  constructor(private categorieService: CategorieService) {
    console.log('🎯 Composant CategorieListComponent initialisé');
  }

  // Méthode appelée à l'initialisation du composant
  ngOnInit() {
    this.loadCategories();
  }

  // Charger les catégories depuis le service
  // Cette méthode s'abonne aux changements de la liste des catégories
  loadCategories() {
    console.log('🔗 Abonnement aux catégories depuis le composant...');
    
    this.categorieService.categories$.subscribe((categories: Categorie[]) => {
      console.log('📥 Catégories reçues dans le composant:', categories);
      console.log('📊 Nombre de catégories:', categories.length);
      
      this.categories = categories;
      this.applyFilters();
      
      console.log('✅ Catégories filtrées:', this.filteredCategories.length);
    });
  }

  // Appliquer les filtres de recherche, tri et pagination
  applyFilters() {
    let filtered = [...this.categories];

    // Recherche : filtrer selon le terme de recherche
    if (this.searchTerm) {
      filtered = this.categorieService.searchCategories(this.searchTerm);
    }

    // Tri : trier selon le champ et la direction sélectionnés
    if (this.sortField) {
      filtered.sort((a, b) => {
        const aValue = this.getFieldValue(a, this.sortField);
        const bValue = this.getFieldValue(b, this.sortField);
        
        if (aValue < bValue) return this.sortDirection === 'asc' ? -1 : 1;
        if (aValue > bValue) return this.sortDirection === 'asc' ? 1 : -1;
        return 0;
      });
    }

    this.filteredCategories = filtered;
    this.totalPages = Math.ceil(this.filteredCategories.length / this.itemsPerPage);
    
    // Réajuster la page courante si nécessaire
    if (this.currentPage > this.totalPages) {
      this.currentPage = Math.max(1, this.totalPages);
    }
  }

  // Obtenir la valeur d'un champ pour le tri
  getFieldValue(obj: any, field: string): any {
    return obj[field] || '';
  }

  // Déclencher la recherche quand l'utilisateur tape dans le champ
  onSearch() {
    this.currentPage = 1; // Retourner à la première page
    this.applyFilters();
  }

  // Trier par un champ donné
  sort(field: string) {
    if (this.sortField === field) {
      // Si on clique sur le même champ, inverser la direction
      this.sortDirection = this.sortDirection === 'asc' ? 'desc' : 'asc';
    } else {
      // Nouveau champ : commencer par ordre ascendant
      this.sortField = field;
      this.sortDirection = 'asc';
    }
    this.applyFilters();
  }

  // Obtenir les catégories pour la page courante (pagination)
  getPaginatedCategories(): Categorie[] {
    const startIndex = (this.currentPage - 1) * this.itemsPerPage;
    const endIndex = startIndex + this.itemsPerPage;
    return this.filteredCategories.slice(startIndex, endIndex);
  }

  // Navigation entre les pages
  goToPage(page: number) {
    if (page >= 1 && page <= this.totalPages) {
      this.currentPage = page;
    }
  }

  // Ouvrir la modal pour créer une nouvelle catégorie
  openNewCategorieModal() {
    this.selectedCategorie = null;
    this.isModalVisible = true;
  }

  // Ouvrir la modal pour modifier une catégorie existante
  editCategorie(categorie: Categorie) {
    this.selectedCategorie = categorie;
    this.isModalVisible = true;
    this.activeDropdown = null; // Fermer le dropdown
  }

  // Fermer la modal
  closeModal() {
    this.isModalVisible = false;
    this.selectedCategorie = null;
  }

  // Gérer la sauvegarde d'une catégorie (callback de la modal)
  onCategorieSaved(categorie: Categorie) {
    console.log('Catégorie sauvegardée:', categorie);
    this.loadCategories(); // Recharger la liste
  }

  // Gérer le dropdown des actions (modifier/supprimer)
  // Cette méthode ouvre/ferme le menu dropdown pour une catégorie spécifique
  toggleDropdown(categorieId: number | undefined, event: Event) {
    event.stopPropagation(); // Empêche la propagation de l'événement
    // Si l'ID est undefined, on le convertit en null pour la comparaison
    const id = categorieId || null;
    this.activeDropdown = this.activeDropdown === id ? null : id;
  }

  // Fermer tous les dropdowns
  closeDropdown() {
    this.activeDropdown = null;
  }

  // Supprimer une catégorie (placeholder - endpoint à implémenter)
  deleteCategorie(categorie: Categorie) {
    if (confirm(`Êtes-vous sûr de vouloir supprimer la catégorie "${categorie.categorie}" ?`)) {
      // TODO: Implémenter la suppression via l'API quand l'endpoint sera disponible
      console.log('Suppression de la catégorie:', categorie);
      this.activeDropdown = null;
    }
  }

  // Fonction de suivi pour optimiser le rendu de la liste
  trackByCategorieId(index: number, categorie: Categorie): any {
    return categorie.id || index;
  }

  // Obtenir le texte de l'échéance formaté
  getEcheanceText(jours: number): string {
    return `${jours} jour${jours > 1 ? 's' : ''}`;
  }

  // Méthode de test pour diagnostiquer les problèmes d'API
  testApiConnection(): void {
    console.log('🧪 Test manuel de l\'API depuis le composant...');
    this.categorieService.testApiConnection();
  }

  // Forcer le rechargement des catégories
  forceReload(): void {
    console.log('🔄 Rechargement forcé des catégories...');
    this.categorieService.loadCategories();
  }

  // Configurer le token Bearer (méthode temporaire pour les tests)
  setToken(): void {
    const token = prompt('Entrez votre token Bearer:');
    if (token) {
      this.categorieService.setBearerToken(token);
      console.log('✅ Token configuré, rechargement des données...');
      this.forceReload();
    }
  }
}