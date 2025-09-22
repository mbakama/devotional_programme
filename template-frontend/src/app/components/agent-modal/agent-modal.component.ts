import { Component, EventEmitter, Input, Output, OnInit } from '@angular/core';
import { Agent, CreateAgentRequest } from '../../models/agent.model';
import { AgentService } from '../../services/agent.service';

@Component({
  selector: 'app-agent-modal',
  templateUrl: './agent-modal.component.html',
  styleUrls: ['./agent-modal.component.css']
})
export class AgentModalComponent implements OnInit {
  @Input() isVisible = false;
  @Input() agent: Agent | null = null;
  @Output() close = new EventEmitter<void>();
  @Output() agentSaved = new EventEmitter<Agent>();

  newAgent: Agent = {
    matricule: '',
    prenom: '',
    nom: '',
    postnom: '',
    sexe: 'Masculin',
    nif: '',
    telephone: '',
    statut: 1,
    avatar: '',
    fk_Bureau: 0,
    fk_Grade: 0,
    fk_Fonction: 0,
    fk_Etat: 1
  };

  isLoading = false;
  errorMessage = '';

  constructor(private agentService: AgentService) {}

  ngOnInit() {
    if (this.agent) {
      this.newAgent = { ...this.agent };
    }
  }

  closeModal() {
    this.close.emit();
    this.resetForm();
  }

  resetForm() {
    this.newAgent = {
      matricule: '',
      prenom: '',
      nom: '',
      postnom: '',
      sexe: 'Masculin',
      nif: '',
      telephone: '',
      statut: 1,
      avatar: '',
      fk_Bureau: 0,
      fk_Grade: 0,
      fk_Fonction: 0,
      fk_Etat: 1
    };
    this.errorMessage = '';
  }

  saveAgent() {
    if (!this.isFormValid()) {
      this.errorMessage = 'Veuillez remplir tous les champs obligatoires';
      return;
    }

    this.isLoading = true;
    this.errorMessage = '';

    const request: CreateAgentRequest = {
      fkUtilisateurCreat: "1089",
      listAgent: [this.newAgent]
    };

    this.agentService.saveAgent(request).subscribe({
      next: (response: any) => {
        console.log('Agent sauvegardé avec succès:', response);
        this.agentSaved.emit(this.newAgent);
        this.agentService.loadAgents();
        this.closeModal();
        this.isLoading = false;
      },
      error: (error: any) => {
        console.error('Erreur lors de la sauvegarde:', error);
        this.errorMessage = 'Erreur lors de la sauvegarde de l\'agent';
        this.isLoading = false;
      }
    });
  }

  isFormValid(): boolean {
    return !!(
      this.newAgent.matricule &&
      this.newAgent.nom &&
      this.newAgent.prenom &&
      this.newAgent.postnom &&
      this.newAgent.telephone &&
      this.newAgent.nif
    );
  }

  onOverlayClick(event: Event) {
    if (event.target === event.currentTarget) {
      this.closeModal();
    }
  }
}