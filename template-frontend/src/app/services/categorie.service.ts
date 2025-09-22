import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable, BehaviorSubject } from 'rxjs';
import { Categorie, CreateCategorieRequest, CategorieApiResponse } from '../models/categorie.model';

/**
 * Service pour gérer les opérations CRUD des catégories d'entreprise
 * @Injectable : Décorateur qui permet l'injection de dépendances
 * providedIn: 'root' : Le service est disponible dans toute l'application (singleton)
 */
@Injectable({
  providedIn: 'root'
})
export class CategorieService {
  // URL de base de l'API pour les catégories
  private baseUrl = 'https://api-demanderemboursementcredittva-dev.apps.kubedev.hologram.cd/api-demandeRemboursementCreditTva/api/v1';

  // Token Bearer pour l'authentification (à remplacer par le vrai token)
  // TODO: Récupérer ce token depuis un service d'authentification ou localStorage
  private bearerToken = 'YOUR_BEARER_TOKEN_HERE'; // Remplacez par votre token réel

  // BehaviorSubject : Observable qui garde la dernière valeur émise
  // Permet de partager l'état des catégories entre plusieurs composants
  private categoriesSubject = new BehaviorSubject<Categorie[]>([]);

  // Observable public que les composants peuvent écouter
  // Le $ à la fin est une convention pour indiquer que c'est un Observable
  public categories$ = this.categoriesSubject.asObservable();

  /**
   * Constructeur du service
   * @param http : HttpClient injecté pour faire des appels HTTP vers l'API
   * Angular injecte automatiquement HttpClient grâce au décorateur @Injectable
   */
  constructor(private http: HttpClient) {
    console.log('🚀 Service CategorieService initialisé');
    console.log('🌐 URL de base:', this.baseUrl);
    this.loadCategories(); // Charger les catégories au démarrage du service
  }

  /**
   * Créer les headers HTTP avec le token Bearer pour l'authentification
   * @returns HttpHeaders : Headers configurés avec l'authentification
   */
  private createAuthHeaders(): HttpHeaders {
    return new HttpHeaders({
      'Authorization': `Bearer ${this.bearerToken}`,
      'Content-Type': 'application/json'
    });
  }

  /**
   * Définir le token Bearer pour l'authentification
   * @param token : Le token d'authentification à utiliser
   */
  setBearerToken(token: string): void {
    this.bearerToken = token;
    console.log('🔑 Token Bearer mis à jour');
  }

  /**
   * Récupérer toutes les catégories depuis l'API
   * @returns Observable<CategorieApiResponse> : Un Observable qui émet la réponse de l'API
   * Observable : Pattern asynchrone d'Angular pour gérer les données qui arrivent dans le temps
   */
  getAllCategories(): Observable<CategorieApiResponse> {
    const url = `${this.baseUrl}/getAllCategorieEntreprise`;
    const headers = this.createAuthHeaders();
    
    console.log('🌐 Appel GET vers:', url);
    console.log('🔑 Headers d\'authentification:', headers.get('Authorization'));
    
    return this.http.get<CategorieApiResponse>(url, { headers });
  }

  /**
   * Méthode de test pour vérifier la connectivité à l'API
   * Cette méthode peut être appelée manuellement pour diagnostiquer les problèmes
   */
  testApiConnection(): void {
    console.log('🧪 Test de connexion à l\'API...');
    
    const headers = this.createAuthHeaders();
    console.log('🔑 Test avec token:', headers.get('Authorization'));

    // Test avec une requête authentifiée
    this.http.get(`${this.baseUrl}/getAllCategorieEntreprise`, { headers }).subscribe({
      next: (response) => {
        console.log('✅ Test API réussi:', response);
      },
      error: (error) => {
        console.error('❌ Test API échoué:', error);

        // Diagnostics détaillés
        if (error.status === 0) {
          console.error('🚫 Erreur CORS ou réseau - L\'API n\'est pas accessible');
        } else if (error.status === 401) {
          console.error('🔐 Erreur d\'authentification - Token invalide ou expiré');
        } else if (error.status === 404) {
          console.error('🔍 Endpoint non trouvé - Vérifiez l\'URL');
        } else if (error.status === 500) {
          console.error('🔥 Erreur serveur - L\'API a un problème interne');
        } else {
          console.error('❓ Erreur inconnue:', error.status, error.statusText);
        }
      }
    });
  }

  /**
   * Sauvegarder une nouvelle catégorie via l'API
   * @param request : Objet contenant les données de la catégorie à créer
   * @returns Observable<any> : Observable qui émet la réponse de l'API
   * Note: L'endpoint de création n'est pas fourni, on utilise un placeholder
   */
  saveCategorie(request: CreateCategorieRequest): Observable<any> {
    const headers = this.createAuthHeaders();
    // TODO: Remplacer par l'endpoint réel de création quand il sera disponible
    return this.http.post(`${this.baseUrl}/saveCategorie`, request, { headers });
  }

  /**
   * Charger les catégories depuis l'API et mettre à jour le BehaviorSubject
   * Cette méthode fait appel à l'API et met à jour l'état local
   * Tous les composants qui écoutent categories$ seront automatiquement notifiés
   */
  loadCategories(): void {
    console.log('🔄 Chargement des catégories depuis l\'API...');
    console.log('📡 URL appelée:', `${this.baseUrl}/getAllCategorieEntreprise`);

    this.getAllCategories().subscribe({
      next: (response) => {
        console.log('✅ Réponse reçue de l\'API:', response);

        // Si la réponse est valide, on met à jour le BehaviorSubject
        if (response.code === '200' && response.content) {
          console.log('📊 Nombre de catégories reçues:', response.content.length);
          this.categoriesSubject.next(response.content); // Émet la nouvelle liste
        } else {
          console.warn('⚠️ Réponse API invalide ou vide:', response);
        }
      },
      error: (error) => {
        console.error('❌ Erreur lors du chargement des catégories:', error);
        console.error('🔍 Détails de l\'erreur:', {
          status: error.status,
          statusText: error.statusText,
          message: error.message,
          url: error.url
        });
      }
    });
  }

  /**
   * Obtenir la liste actuelle des catégories sans s'abonner
   * @returns Categorie[] : Tableau des catégories actuellement en mémoire
   * .value permet d'accéder à la valeur actuelle du BehaviorSubject
   */
  getCurrentCategories(): Categorie[] {
    return this.categoriesSubject.value;
  }

  /**
   * Rechercher des catégories selon un terme de recherche
   * @param searchTerm : Terme à rechercher dans les champs de la catégorie
   * @returns Categorie[] : Tableau des catégories qui correspondent à la recherche
   * Cette méthode filtre localement sans appel API pour une recherche rapide
   */
  searchCategories(searchTerm: string): Categorie[] {
    const categories = this.getCurrentCategories();
    if (!searchTerm) return categories; // Si pas de terme, retourner toutes les catégories

    // Filtrer les catégories selon plusieurs critères
    return categories.filter(categorie =>
      categorie.categorie.toLowerCase().includes(searchTerm.toLowerCase()) ||
      categorie.description_categorie.toLowerCase().includes(searchTerm.toLowerCase()) ||
      categorie.echeance_remboursement.toString().includes(searchTerm)
    );
  }
}