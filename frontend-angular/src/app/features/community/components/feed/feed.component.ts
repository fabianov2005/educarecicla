import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { HttpClient } from '@angular/common/http';
import { FormsModule } from '@angular/forms';

@Component({
    selector: 'app-feed',
    standalone: true,
    imports: [CommonModule, FormsModule],
    template: `
    <div class="feed-container">
      <h1>Comunidade</h1>
      
      <div class="post-form">
        <textarea [(ngModel)]="newPostContent" placeholder="Compartilhe uma dica ou foto de reciclagem..."></textarea>
        <button (click)="createPost()" [disabled]="!newPostContent">Publicar</button>
      </div>

      <div class="post-list">
        <div class="post" *ngFor="let post of posts">
          <div class="post-header">
            <strong>&#64;{{post.username}}</strong>
            <span>{{post.createdAt | date:'short'}}</span>
          </div>
          <p>{{post.content}}</p>
        </div>
      </div>
    </div>
  `,
    styles: [`
    .feed-container { max-width: 600px; margin: 0 auto; padding: 1rem; }
    .post-form { margin-bottom: 2rem; display: flex; flex-direction: column; gap: 0.5rem; }
    textarea { padding: 1rem; border-radius: 8px; border: 1px solid #ccc; height: 100px; }
    button { background: #007bff; color: white; border: none; padding: 0.5rem; border-radius: 4px; align-self: flex-end; }
    .post { background: white; padding: 1.5rem; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); margin-bottom: 1rem; }
    .post-header { display: flex; justify-content: space-between; margin-bottom: 0.5rem; font-size: 0.9rem; color: #666; }
  `]
})
export class FeedComponent implements OnInit {
    posts: any[] = [];
    newPostContent = '';

    constructor(private http: HttpClient) { }

    ngOnInit() {
        this.loadPosts();
    }

    loadPosts() {
        this.http.get<any[]>('http://localhost:8080/api/community/posts').subscribe(data => this.posts = data);
    }

    createPost() {
        this.http.post('http://localhost:8080/api/community/posts', { content: this.newPostContent }).subscribe(() => {
            this.newPostContent = '';
            this.loadPosts();
        });
    }
}
