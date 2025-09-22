/**
 * Interface TypeScript pour représenter une catégorie d'entreprise
 * Cette interface définit la structure des données de catégorie
 */
export interface Categorie {
  id?: number;                    // ID unique de la catégorie (optionnel, généré par l'API)
  categorie: string;              // Nom de la catégorie (ex: "Categorie A")
  description_categorie: string;  // Description de la catégorie (ex: "Entreprise à risque faible")
  echeance_remboursement: number; // Délai de remboursement en jours (ex: 30, 60, 90)
}

/**
 * Interface pour la requête de création de catégorie
 * Structure attendue par l'API pour créer une nouvelle catégorie
 * Correspond exactement à l'objet attendu par l'endpoint saveCategorieEntreprise
 */
export interface CreateCategorieRequest {
  categorie: string;              // Nom de la catégorie (ex: "HIDS")
  description_categorie: string;   // Description de la catégorie (ex: "Hologram Identification Services")
  echeance_remboursement: number;  // Délai de remboursement en jours (ex: 20)
}

/**
 * Interface pour la réponse de l'API lors de la récupération des catégories
 * Cette structure correspond à ce que l'API retourne
 */
export interface CategorieApiResponse {
  code: string;        // Code de statut de la réponse (ex: "200" pour succès)
  message: string;     // Message descriptif de la réponse
  content: Categorie[]; // Tableau des catégories retournées par l'API
}