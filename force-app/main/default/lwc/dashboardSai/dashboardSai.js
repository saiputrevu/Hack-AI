import { LightningElement } from 'lwc';

export default class DashboardSai extends LightningElement {
    // Component logic can be added here
    // For now, this is a container component that orchestrates all child components
    
    handleExportReport() {
        // Export functionality can be implemented here
        console.log('Export report clicked');
    }
    
    handleRefresh() {
        // Refresh functionality can be implemented here
        console.log('Refresh clicked');
    }
} 