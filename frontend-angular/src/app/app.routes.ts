import { Routes } from '@angular/router';
import { LoginComponent } from './features/auth/components/login/login.component';
import { ContentListComponent } from './features/content/components/content-list/content-list.component';
import { RecognitionComponent } from './features/ai/components/recognition/recognition.component';
import { FeedComponent } from './features/community/components/feed/feed.component';
import { LeaderboardComponent } from './features/gamification/components/leaderboard/leaderboard.component';
import { ImpactReportComponent } from './features/location/components/impact-report/impact-report.component';
import { BarcodeScannerComponent } from './features/barcode/components/barcode-scanner/barcode-scanner.component';
import { authGuard } from './core/guards/auth.guard';

export const routes: Routes = [
    { path: 'login', component: LoginComponent },
    { path: 'contents', component: ContentListComponent, canActivate: [authGuard] },
    { path: 'identify', component: RecognitionComponent, canActivate: [authGuard] },
    { path: 'community', component: FeedComponent, canActivate: [authGuard] },
    { path: 'leaderboard', component: LeaderboardComponent, canActivate: [authGuard] },
    { path: 'impact', component: ImpactReportComponent, canActivate: [authGuard] },
    { path: 'barcode', component: BarcodeScannerComponent, canActivate: [authGuard] },
    { path: '', redirectTo: '/contents', pathMatch: 'full' }
];
