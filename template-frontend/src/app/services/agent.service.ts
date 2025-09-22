import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, BehaviorSubject } from 'rxjs';
import { Agent, CreateAgentRequest, AgentApiResponse } from '../models/agent.model';

/**
 * Service pour gérer les opérations CRUD des agents
 * @Injectable : Décorateur qui permet l'injection de dépendances
 * providedIn: 'root' : Le service est disponible dans toute l'application (singleton)
 */
@Injectable({
    providedIn: 'root'
})
export class AgentService {
    // URL de base de l'API pour les agents (via proxy pour éviter les problèmes CORS)
    private baseUrl = 'https://demo.hologram.cd/ms_gestion_personnel/agent/';

    // BehaviorSubject : Observable qui garde la dernière valeur émise
    // Permet de partager l'état des agents entre plusieurs composants
    private agentsSubject = new BehaviorSubject<Agent[]>([]);

    // Observable public que les composants peuvent écouter
    // Le $ à la fin est une convention pour indiquer que c'est un Observable
    public agents$ = this.agentsSubject.asObservable();

    /**
     * Constructeur du service
     * @param http : HttpClient injecté pour faire des appels HTTP vers l'API
     * Angular injecte automatiquement HttpClient grâce au décorateur @Injectable
     */
    constructor(private http: HttpClient) {
        this.loadAgents(); // Charger les agents au démarrage du service
    }

    /**
     * Récupérer tous les agents depuis l'API
     * @returns Observable<AgentApiResponse> : Un Observable qui émet la réponse de l'API
     * Observable : Pattern asynchrone d'Angular pour gérer les données qui arrivent dans le temps
     */
    getAllAgents(): Observable<AgentApiResponse> {
        return this.http.get<AgentApiResponse>(`${this.baseUrl}/getAgentAll`);
    }

    /**
     * Sauvegarder un nouvel agent via l'API
     * @param request : Objet contenant les données de l'agent à créer
     * @returns Observable<any> : Observable qui émet la réponse de l'API
     */
    saveAgent(request: CreateAgentRequest): Observable<any> {
        return this.http.post(`${this.baseUrl}/saveAgent/`, request);
    }

    /**
     * Charger les agents depuis l'API et mettre à jour le BehaviorSubject
     * Cette méthode fait appel à l'API et met à jour l'état local
     * Tous les composants qui écoutent agents$ seront automatiquement notifiés
     */
    loadAgents(): void {
        this.getAllAgents().subscribe({
            next: (response) => {
                // Si la réponse est valide, on met à jour le BehaviorSubject
                if (response.code === '200' && response.content) {
                    this.agentsSubject.next(response.content); // Émet la nouvelle liste
                }
            },
            error: (error) => {
                console.error('Erreur lors du chargement des agents:', error);
            }
        });
    }

    /**
     * Obtenir la liste actuelle des agents sans s'abonner
     * @returns Agent[] : Tableau des agents actuellement en mémoire
     * .value permet d'accéder à la valeur actuelle du BehaviorSubject
     */
    getCurrentAgents(): Agent[] {
        return this.agentsSubject.value;
    }

    /**
     * Rechercher des agents selon un terme de recherche
     * @param searchTerm : Terme à rechercher dans les champs de l'agent
     * @returns Agent[] : Tableau des agents qui correspondent à la recherche
     * Cette méthode filtre localement sans appel API pour une recherche rapide
     */
    searchAgents(searchTerm: string): Agent[] {
        const agents = this.getCurrentAgents();
        if (!searchTerm) return agents; // Si pas de terme, retourner tous les agents

        // Filtrer les agents selon plusieurs critères
        return agents.filter(agent =>
            agent.nom.toLowerCase().includes(searchTerm.toLowerCase()) ||
            agent.prenom.toLowerCase().includes(searchTerm.toLowerCase()) ||
            agent.postnom.toLowerCase().includes(searchTerm.toLowerCase()) ||
            agent.matricule.toLowerCase().includes(searchTerm.toLowerCase()) ||
            agent.telephone.includes(searchTerm)
        );
    }
}