import { Component, OnInit } from '@angular/core';
import { Agent } from '../../models/agent.model';
import { AgentService } from '../../services/agent.service';

@Component({
  selector: 'app-agent-list',
  templateUrl: './agent-list.component.html',
  styleUrls: ['./agent-list.component.css']
})
export class AgentListComponent implements OnInit {

  agents: Agent[] = [];
  filteredAgents: Agent[] = [];
  searchTerm = '';
  isModalVisible = false;
  selectedAgent: Agent | null = null;
  
  currentPage = 1;
  itemsPerPage = 10;
  totalPages = 0;

  sortField = '';
  sortDirection: 'asc' | 'desc' = 'asc';

  activeDropdown: number | null = null;

  constructor(private agentService: AgentService) {}

  ngOnInit() {
    this.loadAgents();
  }

  loadAgents() {
    this.agentService.agents$.subscribe((agents: Agent[]) => {
      this.agents = agents;
      this.applyFilters();
    });
  }

  applyFilters() {
    let filtered = [...this.agents];

    if (this.searchTerm) {
      filtered = this.agentService.searchAgents(this.searchTerm);
    }

    if (this.sortField) {
      filtered.sort((a, b) => {
        const aValue = this.getFieldValue(a, this.sortField);
        const bValue = this.getFieldValue(b, this.sortField);
        
        if (aValue < bValue) return this.sortDirection === 'asc' ? -1 : 1;
        if (aValue > bValue) return this.sortDirection === 'asc' ? 1 : -1;
        return 0;
      });
    }

    this.filteredAgents = filtered;
    this.totalPages = Math.ceil(this.filteredAgents.length / this.itemsPerPage);
    
    if (this.currentPage > this.totalPages) {
      this.currentPage = Math.max(1, this.totalPages);
    }
  }

  getFieldValue(obj: any, field: string): any {
    return obj[field] || '';
  }

  onSearch() {
    this.currentPage = 1;
    this.applyFilters();
  }

  sort(field: string) {
    if (this.sortField === field) {
      this.sortDirection = this.sortDirection === 'asc' ? 'desc' : 'asc';
    } else {
      this.sortField = field;
      this.sortDirection = 'asc';
    }
    this.applyFilters();
  }

  getPaginatedAgents(): Agent[] {
    const startIndex = (this.currentPage - 1) * this.itemsPerPage;
    const endIndex = startIndex + this.itemsPerPage;
    return this.filteredAgents.slice(startIndex, endIndex);
  }

  goToPage(page: number) {
    if (page >= 1 && page <= this.totalPages) {
      this.currentPage = page;
    }
  }

  openNewAgentModal() {
    this.selectedAgent = null;
    this.isModalVisible = true;
  }

  editAgent(agent: Agent) {
    this.selectedAgent = agent;
    this.isModalVisible = true;
    this.activeDropdown = null;
  }

  closeModal() {
    this.isModalVisible = false;
    this.selectedAgent = null;
  }

  onAgentSaved(agent: Agent) {
    console.log('Agent sauvegardé:', agent);
    this.loadAgents();
  }

  toggleDropdown(agentId: number | undefined, event: Event) {
    event.stopPropagation();
    const id = agentId || null;
    this.activeDropdown = this.activeDropdown === id ? null : id;
  }

  closeDropdown() {
    this.activeDropdown = null;
  }

  deleteAgent(agent: Agent) {
    if (confirm(`Êtes-vous sûr de vouloir supprimer l'agent ${agent.prenom} ${agent.nom} ?`)) {
      console.log('Suppression de l\'agent:', agent);
      this.activeDropdown = null;
    }
  }

  getStatusText(statut: number): string {
    return statut === 1 ? 'Actif' : 'Inactif';
  }

  getStatusClass(statut: number): string {
    return statut === 1 ? 'status-active' : 'status-inactive';
  }

  trackByAgentId(index: number, agent: Agent): any {
    return agent.id || index;
  }
}