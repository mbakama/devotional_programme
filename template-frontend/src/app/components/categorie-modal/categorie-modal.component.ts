import { Component, EventEmitter, Input, Output, OnInit } from '@angular/core';
import { Categorie, CreateCategorieRequest } from '../../models/categorie.model';
import { CategorieService } from '../../services/categorie.service';

/**
 * Composant modal pour créer ou modifier une catégorie d'entreprise
 * Cette modal contient un formulaire avec tous les champs nécessaires pour une catégorie
 */
@Component({
  selector: 'app-categorie-modal', // Sélecteur pour utiliser ce composant dans le HTML
  templateUrl: './categorie-modal.component.html', // Template HTML de la modal
  styleUrls: ['./categorie-modal.component.css'] // Styles CSS de la modal
})
export class CategorieModalComponent implements OnInit {
  // @Input() : Propriétés qui peuvent être passées depuis le composant parent
  @Input() isVisible = false; // Contrôle la visibilité de la modal
  @Input() categorie: Categorie | null = null; // Catégorie à modifier (null pour création)
  
  // @Output() : Événements émis vers le composant parent
  @Output() close = new EventEmitter<void>(); // Événement de fermeture de la modal
  @Output() categorieSaved = new EventEmitter<Categorie>(); // Événement après sauvegarde réussie

  // Formulaire pour nouvelle catégorie avec valeurs par défaut
  newCategorie: Categorie = {
    categorie: '',
    description_categorie: '',
    echeance_remboursement: 30 // Valeur par défaut : 30 jours
  };

  // États du composant
  isLoading = false; // Indique si une opération est en cours
  errorMessage = ''; // Message d'erreur à afficher

  // Injection du service CategorieService pour les opérations CRUD
  constructor(private categorieService: CategorieService) {}

  // Méthode appelée à l'initialisation du composant
  // Si une catégorie est passée en paramètre, on pré-remplit le formulaire
  ngOnInit() {
    if (this.categorie) {
      this.newCategorie = { ...this.categorie }; // Copie des données de la catégorie à modifier
    }
  }

  // Fermer la modal et réinitialiser le formulaire
  closeModal() {
    this.close.emit();
    this.resetForm();
  }

  // Réinitialiser le formulaire avec les valeurs par défaut
  resetForm() {
    this.newCategorie = {
      categorie: '',
      description_categorie: '',
      echeance_remboursement: 30
    };
    this.errorMessage = '';
  }

  // Sauvegarder la catégorie (création ou modification)
  saveCategorie() {
    // Validation du formulaire avant soumission
    if (!this.isFormValid()) {
      this.errorMessage = 'Veuillez remplir tous les champs obligatoires';
      return;
    }

    this.isLoading = true;
    this.errorMessage = '';

    // Préparer la requête pour l'API
    const request: CreateCategorieRequest = {
      categorie: this.newCategorie.categorie,
      description_categorie: this.newCategorie.description_categorie,
      echeance_remboursement: this.newCategorie.echeance_remboursement
    };

    // Appel de l'API pour sauvegarder la catégorie
    this.categorieService.saveCategorie(request).subscribe({
      next: (response: any) => {
        console.log('Catégorie sauvegardée avec succès:', response);
        this.categorieSaved.emit(this.newCategorie);
        this.categorieService.loadCategories(); // Recharger la liste des catégories
        this.closeModal();
        this.isLoading = false;
      },
      error: (error: any) => {
        console.error('Erreur lors de la sauvegarde:', error);
        this.errorMessage = 'Erreur lors de la sauvegarde de la catégorie';
        this.isLoading = false;
      }
    });
  }

  // Valider que tous les champs obligatoires sont remplis
  isFormValid(): boolean {
    return !!(
      this.newCategorie.categorie &&
      this.newCategorie.description_categorie &&
      this.newCategorie.echeance_remboursement > 0
    );
  }

  // Gérer le clic sur l'overlay (fond de la modal)
  // Ferme la modal si on clique en dehors du contenu
  onOverlayClick(event: Event) {
    if (event.target === event.currentTarget) {
      this.closeModal();
    }
  }
}