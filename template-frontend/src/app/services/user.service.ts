// Service pour gérer les opérations CRUD sur les utilisateurs
import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';
import { User } from '../models/user.model';
import { HttpClient } from '@angular/common/http';

@Injectable({
  providedIn: 'root' // Service disponible dans toute l'application
})
export class UserService {
  // Données simulées (en production, ça viendrait d'une API)
  private users: User[] = [
    {
      id: 1,
      nom: 'Jean Dupont',
      email: 'jean.dupont@email.com',
      age: 30,
      telephone: '0123456789',
      adresse: '123 Rue de la Paix, 75001 Paris',
      poste: 'Développeur Full Stack'
    },
    {
      id: 2,
      nom: 'Marie Martin',
      email: 'marie.martin@email.com',
      age: 25,
      telephone: '0987654321',
      adresse: '456 Avenue des Champs, 69000 Lyon',
      poste: 'Designer UX/UI'
    },
    {
      id: 3,
      nom: 'Pierre Durand',
      email: 'pierre.durand@email.com',
      age: 35,
      telephone: '0147258369',
      adresse: '789 Boulevard Saint-Michel, 33000 Bordeaux',
      poste: 'Chef de Projet'
    }
  ];

  // BehaviorSubject pour notifier les composants des changements
  private usersSubject = new BehaviorSubject<User[]>(this.users);
  private nextId = 4; // Pour générer les IDs

  constructor(private http: HttpClient) { }

  // READ - Obtenir tous les utilisateurs
  getUsers(): Observable<User[]> {
    return this.usersSubject.asObservable();
  }

  // READ - Obtenir un utilisateur par ID
  getUserById(id: number): User | undefined {
    return this.users.find(user => user.id === id);
  }

  // CREATE - Ajouter un nouvel utilisateur
  addUser(user: Omit<User, 'id'>): void {
    const newUser: User = {
      ...user,
      id: this.nextId++
    };
    this.users.push(newUser);
    this.usersSubject.next([...this.users]); // Notifier les observateurs
  }

  // UPDATE - Modifier un utilisateur existant
  updateUser(updatedUser: User): void {
    const index = this.users.findIndex(user => user.id === updatedUser.id);
    if (index !== -1) {
      this.users[index] = updatedUser;
      this.usersSubject.next([...this.users]);
    }
  }

  // DELETE - Supprimer un utilisateur
  deleteUser(id: number): void {
    this.users = this.users.filter(user => user.id !== id);
    this.usersSubject.next([...this.users]);
  }

  getUtilisateurs() {
    const apiUrl = 'https://jsonplaceholder.typicode.com/posts';

    return this.http.get(apiUrl)
  }

  // Récupérer tous les agents depuis l'API
  getAgentAll(): Observable<any> {
    return this.http.get<any>('https://demo.hologram.cd/ms_gestion_personnel/agent/getAgentAll');
  }

}