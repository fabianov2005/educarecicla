import { Component, HostListener } from '@angular/core';
import { RouterOutlet, RouterLink, RouterLinkActive } from '@angular/router';
import { CommonModule } from '@angular/common';
import { AuthService } from './core/services/auth.service';
import { HttpClient } from '@angular/common/http';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [RouterOutlet, RouterLink, RouterLinkActive, CommonModule],
  template: `
    <!-- ===== Top Navbar ===== -->
    <nav class="navbar">
      <div class="logo">♻️ EducaRecicla</div>

      <!-- Desktop links -->
      <div class="nav-links" [class.open]="menuOpen">
        <a routerLink="/contents"   routerLinkActive="active" (click)="closeMenu()">📚 Conteúdo</a>
        <a routerLink="/identify"   routerLinkActive="active" (click)="closeMenu()">🔍 Identificar</a>
        <a routerLink="/community"  routerLinkActive="active" (click)="closeMenu()">💬 Comunidade</a>
        <a routerLink="/leaderboard" routerLinkActive="active" (click)="closeMenu()">🏆 Ranking</a>
        <a routerLink="/impact"     routerLinkActive="active" (click)="closeMenu()">🌍 Impacto</a>
        <a routerLink="/barcode"    routerLinkActive="active" (click)="closeMenu()">📷 Scanner</a>

        <ng-container *ngIf="(authService.currentUser | async)?.token; else guest">
          <span class="user-info">Nível {{progress?.level || 1}} · {{progress?.points || 0}} pts</span>
          <a href="#" (click)="logout($event)">🚪 Sair</a>
        </ng-container>
        <ng-template #guest>
          <a routerLink="/login" (click)="closeMenu()">🔑 Entrar</a>
        </ng-template>
      </div>

      <!-- Hamburger (mobile) -->
      <button class="hamburger" [class.open]="menuOpen" (click)="toggleMenu()" aria-label="Menu">
        <span></span><span></span><span></span>
      </button>
    </nav>

    <!-- ===== Page content ===== -->
    <div class="container">
      <router-outlet></router-outlet>
    </div>

    <!-- ===== Bottom Nav (mobile) ===== -->
    <nav class="bottom-nav">
      <a routerLink="/contents"    routerLinkActive="active">
        <span class="icon">📚</span>Conteúdo
      </a>
      <a routerLink="/identify"    routerLinkActive="active">
        <span class="icon">🔍</span>IA
      </a>
      <a routerLink="/community"   routerLinkActive="active">
        <span class="icon">💬</span>Feed
      </a>
      <a routerLink="/leaderboard" routerLinkActive="active">
        <span class="icon">🏆</span>Ranking
      </a>
      <a routerLink="/impact"      routerLinkActive="active">
        <span class="icon">🌍</span>Impacto
      </a>
    </nav>
  `
})
export class AppComponent {
  progress: any;
  menuOpen = false;

  constructor(public authService: AuthService, private http: HttpClient) {
    this.authService.currentUser.subscribe(user => {
      if (user?.token) this.loadProgress();
    });
  }

  loadProgress() {
    this.http.get('http://localhost:8080/api/gamification/progress')
      .subscribe({ next: p => this.progress = p, error: () => { } });
  }

  toggleMenu() { this.menuOpen = !this.menuOpen; }
  closeMenu() { this.menuOpen = false; }

  // Close menu on ESC or click outside
  @HostListener('document:keydown.escape')
  onEsc() { this.closeMenu(); }

  logout(event: Event) {
    event.preventDefault();
    this.authService.logout();
    this.closeMenu();
    window.location.href = '/login';
  }
}
