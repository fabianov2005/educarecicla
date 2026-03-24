import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { AuthService } from '../../../../core/services/auth.service';

@Component({
  selector: 'app-login',
  standalone: true,
  imports: [CommonModule, FormsModule],
  template: `
    <div class="auth-bg">
      <div class="auth-card">

        <!-- Logo / Header -->
        <div class="auth-header">
          <div class="logo">♻️</div>
          <h1>EducaRecicla</h1>
          <p>{{ isRegister ? 'Crie sua conta gratuita' : 'Bem-vindo de volta!' }}</p>
        </div>

        <!-- Tab Toggle -->
        <div class="tab-bar">
          <button class="tab" [class.active]="!isRegister" (click)="switchMode(false)">Entrar</button>
          <button class="tab" [class.active]="isRegister"  (click)="switchMode(true)">Cadastrar</button>
        </div>

        <!-- LOGIN FORM -->
        <form *ngIf="!isRegister" (ngSubmit)="onLogin()" class="auth-form">
          <div class="field">
            <label>Usuário</label>
            <input type="text" [(ngModel)]="username" name="username" placeholder="Digite seu usuário" required>
          </div>
          <div class="field">
            <label>Senha</label>
            <input type="password" [(ngModel)]="password" name="password" placeholder="Digite sua senha" required>
          </div>
          <div *ngIf="error" class="alert alert-error">⚠️ {{ error }}</div>
          <button type="submit" class="btn-main" [disabled]="loading">
            {{ loading ? 'Entrando...' : '→ Entrar' }}
          </button>
          <p class="toggle-hint">Não tem conta? <a (click)="switchMode(true)">Cadastre-se</a></p>
        </form>

        <!-- REGISTER FORM -->
        <form *ngIf="isRegister" (ngSubmit)="onRegister()" class="auth-form">
          <div class="field">
            <label>Usuário</label>
            <input type="text" [(ngModel)]="regUsername" name="regUsername" placeholder="Escolha um usuário" required>
          </div>
          <div class="field">
            <label>E-mail</label>
            <input type="email" [(ngModel)]="regEmail" name="regEmail" placeholder="seu@email.com" required>
          </div>
          <div class="field">
            <label>Senha</label>
            <input type="password" [(ngModel)]="regPassword" name="regPassword" placeholder="Mínimo 6 caracteres" required>
          </div>
          <div *ngIf="error"   class="alert alert-error">⚠️ {{ error }}</div>
          <div *ngIf="success" class="alert alert-success">✅ {{ success }}</div>
          <button type="submit" class="btn-main" [disabled]="loading">
            {{ loading ? 'Cadastrando...' : '✓ Criar Conta' }}
          </button>
          <p class="toggle-hint">Já tem conta? <a (click)="switchMode(false)">Entrar</a></p>
        </form>

      </div>
    </div>
  `,
  styles: [`
    .auth-bg {
      min-height: 100vh;
      background: linear-gradient(135deg, #1b5e20 0%, #2e7d32 40%, #388e3c 100%);
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 1rem;
      font-family: 'Inter', sans-serif;
    }

    .auth-card {
      background: rgba(255,255,255,0.97);
      border-radius: 20px;
      padding: 2.5rem 2rem;
      width: 100%;
      max-width: 400px;
      box-shadow: 0 24px 64px rgba(0,0,0,0.25);
      animation: slideUp 0.4s ease;
    }

    @keyframes slideUp {
      from { opacity: 0; transform: translateY(24px); }
      to   { opacity: 1; transform: translateY(0); }
    }

    .auth-header {
      text-align: center;
      margin-bottom: 1.5rem;
    }
    .logo { font-size: 3rem; margin-bottom: 0.3rem; }
    .auth-header h1 { margin: 0; font-size: 1.6rem; color: #1b5e20; }
    .auth-header p  { margin: 0.3rem 0 0; color: #666; font-size: 0.9rem; }

    .tab-bar {
      display: flex;
      background: #f0f4f0;
      border-radius: 10px;
      padding: 4px;
      margin-bottom: 1.5rem;
      gap: 4px;
    }
    .tab {
      flex: 1;
      border: none;
      background: transparent;
      border-radius: 7px;
      padding: 0.6rem;
      font-weight: 600;
      font-size: 0.9rem;
      cursor: pointer;
      color: #666;
      transition: all 0.2s ease;
    }
    .tab.active {
      background: white;
      color: #2e7d32;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }

    .auth-form { display: flex; flex-direction: column; gap: 1rem; }

    .field { display: flex; flex-direction: column; gap: 0.4rem; }
    .field label { font-size: 0.85rem; font-weight: 600; color: #444; }
    .field input {
      padding: 0.75rem 1rem;
      border: 1.5px solid #ddd;
      border-radius: 8px;
      font-size: 0.95rem;
      transition: border-color 0.2s;
      outline: none;
    }
    .field input:focus { border-color: #4caf50; }

    .alert {
      border-radius: 8px;
      padding: 0.7rem 1rem;
      font-size: 0.85rem;
    }
    .alert-error   { background: #ffebee; color: #c62828; border: 1px solid #ef9a9a; }
    .alert-success { background: #e8f5e9; color: #2e7d32; border: 1px solid #a5d6a7; }

    .btn-main {
      background: linear-gradient(135deg, #2e7d32, #4caf50);
      color: white;
      border: none;
      padding: 0.9rem;
      border-radius: 8px;
      font-size: 1rem;
      font-weight: 700;
      cursor: pointer;
      transition: opacity 0.2s;
      margin-top: 0.3rem;
    }
    .btn-main:hover:not(:disabled) { opacity: 0.9; }
    .btn-main:disabled { opacity: 0.6; cursor: not-allowed; }

    .toggle-hint {
      text-align: center;
      font-size: 0.85rem;
      color: #666;
      margin: 0;
    }
    .toggle-hint a {
      color: #2e7d32;
      font-weight: 700;
      cursor: pointer;
      text-decoration: underline;
    }
  `]
})
export class LoginComponent {
  // Login
  username = '';
  password = '';

  // Register
  regUsername = '';
  regEmail = '';
  regPassword = '';

  // State
  isRegister = false;
  loading = false;
  error = '';
  success = '';

  constructor(private authService: AuthService, private router: Router) { }

  switchMode(register: boolean) {
    this.isRegister = register;
    this.error = '';
    this.success = '';
  }

  onLogin() {
    this.loading = true;
    this.error = '';
    this.authService.login(this.username, this.password).subscribe({
      next: () => this.router.navigate(['/']),
      error: () => {
        this.error = 'Usuário ou senha inválidos.';
        this.loading = false;
      }
    });
  }

  onRegister() {
    if (this.regPassword.length < 6) {
      this.error = 'A senha deve ter pelo menos 6 caracteres.';
      return;
    }
    this.loading = true;
    this.error = '';
    this.success = '';

    this.authService.register({
      username: this.regUsername,
      email: this.regEmail,
      password: this.regPassword
    }).subscribe({
      next: () => {
        this.success = 'Conta criada! Faça login agora.';
        this.loading = false;
        // Auto-switch to login tab after 1.5s
        setTimeout(() => this.switchMode(false), 1500);
      },
      error: (err) => {
        this.error = err?.error || 'Erro ao cadastrar. Tente outro usuário ou e-mail.';
        this.loading = false;
      }
    });
  }
}
