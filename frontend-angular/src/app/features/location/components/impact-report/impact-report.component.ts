import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { HttpClient } from '@angular/common/http';

@Component({
    selector: 'app-impact-report',
    standalone: true,
    imports: [CommonModule],
    template: `
    <div class="report-container">
      <h1>Relatório de Impacto Local</h1>
      <p>Dados baseados na sua localização atual.</p>
      
      <div *ngIf="report" class="stats-grid">
        <div class="stat-card">
          <h4>Taxa de Reciclagem</h4>
          <div class="value">{{report.recyclingRate}}%</div>
        </div>
        <div class="stat-card">
          <h4>Lixo em Aterros</h4>
          <div class="value">{{report.landfillVolume}}</div>
        </div>
        <div class="stat-card">
          <h4>CO₂ Evitado</h4>
          <div class="value">{{report.co2Averted}}</div>
        </div>
        <div class="stat-card">
          <h4>Empregos Criados</h4>
          <div class="value">{{report.jobsCreated}}</div>
        </div>
      </div>
      
      <div *ngIf="report" class="message">
        <p>{{report.message}}</p>
      </div>
    </div>
  `,
    styles: [`
    .report-container { max-width: 900px; margin: 0 auto; padding: 2rem; }
    .stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1.5rem; margin-top: 2rem; }
    .stat-card { background: white; padding: 2rem; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); text-align: center; }
    .stat-card h4 { margin: 0 0 1rem; color: #666; font-weight: normal; }
    .stat-card .value { font-size: 2rem; font-weight: bold; color: #28a745; }
    .message { margin-top: 3rem; padding: 1.5rem; border-radius: 8px; background: #fff5e6; border-left: 5px solid #ff9900; }
  `]
})
export class ImpactReportComponent implements OnInit {
    report: any = null;

    constructor(private http: HttpClient) { }

    ngOnInit() {
        this.http.get<any>('http://localhost:8080/api/location/impact-report?lat=-23.5&lon=-46.6').subscribe(data => this.report = data);
    }
}
