import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { HttpClient } from '@angular/common/http';

@Component({
    selector: 'app-content-list',
    standalone: true,
    imports: [CommonModule],
    template: `
    <div class="content-list">
      <h1>Conteúdo Educativo</h1>
      <div class="categories">
        <button *ngFor="let cat of categories" (click)="filterByCategory(cat.id)">{{cat.name}}</button>
      </div>
      <div class="cards">
        <div class="card" *ngFor="let item of filteredContents">
          <h3>{{item.title}}</h3>
          <p>{{item.body}}</p>
          <button (click)="consumeContent(item.id)">Marcar como lido (+10 pts)</button>
        </div>
      </div>
    </div>
  `,
    styles: [`
    .content-list { padding: 1rem; }
    .categories { margin-bottom: 2rem; display: flex; gap: 0.5rem; }
    .categories button { padding: 0.5rem 1rem; border: none; border-radius: 20px; cursor: pointer; background: #e0e0e0; }
    .cards { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 1rem; }
    .card { padding: 1.5rem; border: 1px solid #ddd; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); background: white; }
    .card h3 { margin-top: 0; color: #28a745; }
    .card button { margin-top: 1rem; padding: 0.5rem; background: #007bff; color: white; border: none; border-radius: 4px; cursor: pointer; }
  `]
})
export class ContentListComponent implements OnInit {
    contents: any[] = [];
    filteredContents: any[] = [];
    categories: any[] = [];

    constructor(private http: HttpClient) { }

    ngOnInit() {
        this.http.get<any[]>('http://localhost:8080/api/contents/categories').subscribe(cats => this.categories = cats);
        this.http.get<any[]>('http://localhost:8080/api/contents').subscribe(data => {
            this.contents = data;
            this.filteredContents = data;
        });
    }

    filterByCategory(id: number) {
        this.filteredContents = this.contents.filter(c => c.categoryId === id);
    }

    consumeContent(id: number) {
        this.http.post('http://localhost:8080/api/gamification/add-points?points=10', {}).subscribe(() => {
            alert('Parabéns! Você ganhou 10 pontos.');
            window.location.reload(); // Simple way to refresh progress
        });
    }
}
