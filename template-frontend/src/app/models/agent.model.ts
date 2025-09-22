/**
 * Interface TypeScript pour représenter un agent
 * Une interface définit la structure d'un objet (quels champs il doit avoir)
 * Le ? après un nom de propriété signifie que cette propriété est optionnelle
 */
export interface Agent {
  id?: number;              // ID unique de l'agent (optionnel, généré par l'API)
  matricule: string;        // Numéro matricule de l'agent (obligatoire)
  prenom: string;           // Prénom de l'agent (obligatoire)
  nom: string;              // Nom de famille de l'agent (obligatoire)
  postnom: string;          // Post-nom de l'agent (obligatoire)
  sexe: string;             // Sexe : "Masculin" ou "Feminin" (obligatoire)
  nif: string;              // Numéro d'Identification Fiscale (obligatoire)
  telephone: string;        // Numéro de téléphone (obligatoire)
  statut: number;           // Statut : 1 = Actif, 0 = Inactif (obligatoire)
  avatar: string;           // URL ou chemin vers la photo de profil (obligatoire)
  
  // Clés étrangères (Foreign Keys) - optionnelles
  fk_Bureau?: number;       // ID du bureau de l'agent
  fk_Grade?: number;        // ID du grade de l'agent
  fk_Fonction?: number;     // ID de la fonction de l'agent
  fk_Etat?: number;         // ID de l'état de l'agent
  
  // Champs supplémentaires de l'API (optionnels)
  fk_bureau_Id?: number;    // Alternative pour l'ID du bureau
  fk_Etat_Id?: number;      // Alternative pour l'ID de l'état
  fk_Etat_Intitule?: string; // Libellé de l'état (ex: "Employé")
  hasAccount?: number;      // Indique si l'agent a un compte utilisateur
}

/**
 * Interface pour la requête de création d'agent
 * Cette structure correspond exactement à ce que l'API attend
 */
export interface CreateAgentRequest {
  fkUtilisateurCreat: string; // ID de l'utilisateur qui crée l'agent
  listAgent: Agent[];         // Tableau des agents à créer (peut contenir plusieurs agents)
}

/**
 * Interface pour la réponse de l'API lors de la récupération des agents
 * Cette structure correspond à ce que l'API retourne
 */
export interface AgentApiResponse {
  code: string;      // Code de statut de la réponse (ex: "200" pour succès)
  message: string;   // Message descriptif de la réponse
  content: Agent[];  // Tableau des agents retournés par l'API
}