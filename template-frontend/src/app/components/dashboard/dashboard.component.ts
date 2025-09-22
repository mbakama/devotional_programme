// Composant Dashboard avec statistiques
import { Component, OnInit, Output, EventEmitter } from '@angular/core';
import { UserService } from '../../services/user.service';
import { User } from '../../models/user.model';

@Component({
  selector: 'app-dashboard',
  templateUrl: './dashboard.component.html',
  styleUrls: ['./dashboard.component.css']
})
export class DashboardComponent implements OnInit {
  @Output() navigate = new EventEmitter<string>();
  users: User[] = [];
  
  // Statistiques
  stats = {
    totalUsers: 0,
    newUsersThisMonth: 0,
    averageAge: 0,
    activeUsers: 0
  };

  // Données pour les graphiques (simulées)
  ageDistribution = [
    { range: '18-25', count: 0 },
    { range: '26-35', count: 0 },
    { range: '36-45', count: 0 },
    { range: '46+', count: 0 }
  ];

  recentActivities = [
    { action: 'Nouvel utilisateur créé', user: 'Jean Dupont', time: '2 min', icon: '👤' },
    { action: 'Profil modifié', user: 'Marie Martin', time: '15 min', icon: '✏️' },
    { action: 'Utilisateur supprimé', user: 'Paul Durand', time: '1h', icon: '🗑️' },
    { action: 'Connexion', user: 'Sophie Leroy', time: '2h', icon: '🔐' }
  ];

  constructor(private userService: UserService) {}

  ngOnInit(): void {
    this.loadDashboardData();
  }

  // Charger les données du dashboard
  loadDashboardData(): void {
    this.userService.getUsers().subscribe(users => {
      this.users = users;
      this.calculateStats();
      this.calculateAgeDistribution();
    });
  }

  // Calculer les statistiques
  calculateStats(): void {
    this.stats.totalUsers = this.users.length;
    this.stats.activeUsers = this.users.length; // Tous actifs pour la démo
    this.stats.newUsersThisMonth = Math.floor(this.users.length * 0.3); // 30% nouveaux
    
    if (this.users.length > 0) {
      const totalAge = this.users.reduce((sum, user) => sum + user.age, 0);
      this.stats.averageAge = Math.round(totalAge / this.users.length);
    }
  }

  // Calculer la distribution des âges
  calculateAgeDistribution(): void {
    this.ageDistribution.forEach(range => range.count = 0);
    
    this.users.forEach(user => {
      if (user.age >= 18 && user.age <= 25) {
        this.ageDistribution[0].count++;
      } else if (user.age >= 26 && user.age <= 35) {
        this.ageDistribution[1].count++;
      } else if (user.age >= 36 && user.age <= 45) {
        this.ageDistribution[2].count++;
      } else if (user.age >= 46) {
        this.ageDistribution[3].count++;
      }
    });
  }

  // Obtenir le pourcentage pour les barres de progression
  getPercentage(count: number): number {
    return this.stats.totalUsers > 0 ? (count / this.stats.totalUsers) * 100 : 0;
  }

  // Actions rapides
  onQuickAction(action: string): void {
    this.navigate.emit(action);
  }
}