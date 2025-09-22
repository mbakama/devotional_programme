// Composant modal pour créer/modifier un utilisateur
import { Component, EventEmitter, Input, Output, OnInit } from '@angular/core';
import { User } from '../../models/user.model';

@Component({
  selector: 'app-user-modal',
  templateUrl: './user-modal.component.html',
  styleUrls: ['./user-modal.component.css']
})
export class UserModalComponent implements OnInit {
  @Input() isOpen = false;
  @Input() user: User | null = null; // Pour l'édition
  @Input() mode: 'create' | 'edit' = 'create';
  
  @Output() closeModal = new EventEmitter<void>();
  @Output() saveUser = new EventEmitter<Omit<User, 'id'> | User>();

  // Formulaire utilisateur
  userForm = {
    nom: '',
    email: '',
    age: 0,
    telephone: '',
    adresse: '',
    poste: ''
  };

  // Erreurs de validation
  errors: any = {};

  ngOnInit(): void {
    // Si on édite un utilisateur, pré-remplir le formulaire
    if (this.user && this.mode === 'edit') {
      this.userForm = {
        nom: this.user.nom,
        email: this.user.email,
        age: this.user.age,
        telephone: (this.user as any).telephone || '',
        adresse: (this.user as any).adresse || '',
        poste: (this.user as any).poste || ''
      };
    }
  }

  // Fermer le modal
  close(): void {
    this.resetForm();
    this.closeModal.emit();
  }

  // Sauvegarder l'utilisateur
  save(): void {
    if (this.validateForm()) {
      if (this.mode === 'edit' && this.user) {
        // Mode édition
        this.saveUser.emit({
          ...this.user,
          ...this.userForm
        });
      } else {
        // Mode création
        this.saveUser.emit(this.userForm);
      }
      this.close();
    }
  }

  // Validation du formulaire
  validateForm(): boolean {
    this.errors = {};
    let isValid = true;

    // Validation nom
    if (!this.userForm.nom.trim()) {
      this.errors.nom = 'Le nom est requis';
      isValid = false;
    }

    // Validation email
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!this.userForm.email.trim()) {
      this.errors.email = 'L\'email est requis';
      isValid = false;
    } else if (!emailRegex.test(this.userForm.email)) {
      this.errors.email = 'Format d\'email invalide';
      isValid = false;
    }

    // Validation âge
    if (this.userForm.age <= 0) {
      this.errors.age = 'L\'âge doit être supérieur à 0';
      isValid = false;
    }

    // Validation téléphone (optionnel mais format si renseigné)
    if (this.userForm.telephone && !/^\d{10}$/.test(this.userForm.telephone.replace(/\s/g, ''))) {
      this.errors.telephone = 'Format de téléphone invalide (10 chiffres)';
      isValid = false;
    }

    return isValid;
  }

  // Réinitialiser le formulaire
  resetForm(): void {
    this.userForm = {
      nom: '',
      email: '',
      age: 0,
      telephone: '',
      adresse: '',
      poste: ''
    };
    this.errors = {};
  }

  // Gérer le clic sur l'overlay pour fermer
  onOverlayClick(event: Event): void {
    if (event.target === event.currentTarget) {
      this.close();
    }
  }
}