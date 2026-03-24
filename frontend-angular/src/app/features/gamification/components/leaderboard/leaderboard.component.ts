import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { HttpClient } from '@angular/common/http';

@Component({
    selector: 'app-leaderboard',
    standalone: true,
    imports: [CommonModule],
    template: `
    <div class="leaderboard-container">
      <h1>Ranking da Comunidade</h1>
      <table>
        <thead>
          <tr>
            <th>Posição</th>
            <th>Usuário (ID)</th>
            <th>Nível</th>
            <th>Pontos</th>
          </tr>
        </thead>
        <tbody>
          <tr *ngFor="let user of users; let i = index">
            <td>{{i + 1}}</td>
            <td>&#64;usuario_{{user.userId}}</td>
            <td>{{user.level}}</td>
            <td>{{user.points}}</td>
          </tr>
        </tbody>
      </table>
    </div>
  `,
    styles: [`
    .leaderboard-container { max-width: 800px; margin: 0 auto; padding: 1rem; }
    table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
    th, td { padding: 1rem; text-align: left; border-bottom: 1px solid #eee; }
    th { background: #28a745; color: white; }
    tr:hover { background: #f9f9f9; }
  `]
})
export class LeaderboardComponent implements OnInit {
    users: any[] = [];

    constructor(private http: HttpClient) { }

    ngOnInit() {
        this.http.get<any[]>('http://localhost:8080/api/gamification/leaderboard').subscribe(data => this.users = data);
    }
}
