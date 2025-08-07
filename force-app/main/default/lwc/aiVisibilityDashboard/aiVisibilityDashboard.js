import { LightningElement, wire, track } from 'lwc';
import getDashboardData from '@salesforce/apex/AiDashboardController.getDashboardData';

export default class AiVisibilityDashboard extends LightningElement {
    @track dashboardData = {};
    @track isLoading = true;
    @track error = null;

    // Computed properties for data binding
    get aiVisibilityScore() {
        return this.dashboardData.aiVisibilityScore || {};
    }

    get metrics() {
        return this.dashboardData.metrics || {};
    }

    get performanceMetrics() {
        return this.dashboardData.performanceMetrics || {};
    }

    get insights() {
        return this.dashboardData.insights || [];
    }

    get recommendations() {
        return (this.dashboardData.recommendations || []).map(rec => ({
            ...rec,
            priorityClass: `priority-${rec.priority.toLowerCase()}`
        }));
    }

    get lastUpdated() {
        if (this.dashboardData.dashboard?.lastUpdated) {
            return new Date(this.dashboardData.dashboard.lastUpdated).toLocaleString();
        }
        return 'Loading...';
    }

    // Wire service to get dashboard data
    @wire(getDashboardData)
    wiredDashboardData({ error, data }) {
        this.isLoading = false;
        if (data) {
            this.dashboardData = data;
            this.error = null;
        } else if (error) {
            this.error = error;
            console.error('Error loading dashboard data:', error);
        }
    }

    // Handle refresh button click
    handleRefresh() {
        this.isLoading = true;
        // Refresh the data by calling the wire service again
        this.dispatchEvent(new CustomEvent('refresh'));
    }

    // Handle export report
    handleExportReport() {
        // Implementation for exporting dashboard data
        console.log('Exporting dashboard report...');
    }

    // Handle component initialization
    connectedCallback() {
        super.connectedCallback();
        // Any additional initialization logic
    }

    // Handle errors
    handleError(error) {
        this.error = error;
        this.isLoading = false;
        console.error('Dashboard error:', error);
    }

    // Getter for loading state
    get showLoading() {
        return this.isLoading;
    }

    // Getter for error state
    get showError() {
        return this.error;
    }
} 