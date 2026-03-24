import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ZXingScannerModule } from '@zxing/ngx-scanner';
import { BarcodeFormat } from '@zxing/library';

@Component({
    selector: 'app-barcode-scanner',
    standalone: true,
    imports: [CommonModule, ZXingScannerModule],
    template: `
    <div class="scanner-container">
      <h2>Escanear Código de Barras</h2>
      <p>Aponte a câmera para o código de barras da embalagem.</p>
      
      <div class="scanner-wrapper">
        <zxing-scanner
          [formats]="allowedFormats"
          (scanSuccess)="onScanSuccess($event)"
          (scanError)="onScanError($event)"
          (permissionResponse)="onPermissionResponse($event)"
        ></zxing-scanner>
      </div>

      <div *ngIf="scanResult" class="result-card">
        <h3>Resultado do Escaneamento:</h3>
        <p class="code">{{ scanResult }}</p>
        <button class="btn-primary" (click)="searchProduct()">Buscar Produto</button>
      </div>

      <div *ngIf="errorMessage" class="error-msg">
        {{ errorMessage }}
      </div>
    </div>
  `,
    styles: [`
    .scanner-container { padding: 20px; text-align: center; }
    .scanner-wrapper { max-width: 500px; margin: 20px auto; border: 2px solid #2e7d32; border-radius: 8px; overflow: hidden; }
    .result-card { margin-top: 20px; padding: 15px; background: #e8f5e9; border-radius: 8px; border: 1px solid #c8e6c9; }
    .code { font-family: monospace; font-size: 1.2rem; color: #2e7d32; font-weight: bold; }
    .error-msg { color: #d32f2f; margin-top: 10px; }
    .btn-primary { background: #2e7d32; color: white; border: none; padding: 10px 20px; border-radius: 4px; cursor: pointer; }
  `]
})
export class BarcodeScannerComponent {
    scanResult: string | null = null;
    errorMessage: string | null = null;
    allowedFormats = [BarcodeFormat.QR_CODE, BarcodeFormat.EAN_13, BarcodeFormat.CODE_128];

    onScanSuccess(result: string) {
        this.scanResult = result;
        this.errorMessage = null;
    }

    onScanError(error: any) {
        console.error('Scan Error:', error);
        this.errorMessage = 'Erro ao acessar a câmera. Certifique-se de dar as permissões necessárias.';
    }

    onPermissionResponse(response: boolean) {
        if (!response) {
            this.errorMessage = 'Permissão de câmera negada.';
        }
    }

    searchProduct() {
        alert('Buscando informações para o código: ' + this.scanResult);
        // In a real scenario, this would call the backend ProductService
    }
}
