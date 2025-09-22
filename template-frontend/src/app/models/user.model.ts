// Modèle de données pour un utilisateur
export interface User {
  id: number;
  nom: string;
  email: string;
  age: number;
  telephone?: string;
  adresse?: string;
  poste?: string;
}