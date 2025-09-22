import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { ComponentRoutingModule } from './component-routing.module';
import { AgentListComponent } from './agent-list/agent-list.component';
import { DashboardComponent } from './dashboard/dashboard.component';
import { UserListComponent } from './user-list/user-list.component';
import { CategorieListComponent } from './categorie-list/categorie-list.component';
import { HttpClientModule } from '@angular/common/http';
import { FormsModule } from '@angular/forms';
import { SidebarComponent } from './sidebar/sidebar.component';


@NgModule({
  declarations: [
    AgentListComponent,
    UserListComponent,
    DashboardComponent,
    CategorieListComponent,
    SidebarComponent
  ],
  imports: [
    CommonModule,
    ComponentRoutingModule,
    FormsModule,    // Module pour les formulaires (ngModel, etc.)
    HttpClientModule,
  ]
})
export class ComponentModule { }
