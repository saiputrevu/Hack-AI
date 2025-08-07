import { LightningElement, api } from 'lwc';

export default class AiVisibilityInsights extends LightningElement {
    @api insights = [];

    // Computed properties for icon classes
    get insightIconClass() {
        return (insight) => {
            const baseClass = 'insight-icon';
            const typeClass = insight.type || 'neutral';
            return `${baseClass} ${typeClass}`;
        };
    }

    // Event handlers
    handleViewAllInsights() {
        this.dispatchEvent(new CustomEvent('viewallinsights', {
            detail: {
                insights: this.insights
            }
        }));
    }

    handleGenerateReport() {
        this.dispatchEvent(new CustomEvent('generatereport', {
            detail: {
                type: 'insights',
                insights: this.insights
            }
        }));
    }

    // Method to get default insights if none provided
    get defaultInsights() {
        return [
            {
                type: 'positive',
                title: 'Strong Content Performance',
                description: 'Your content is ranking well for target keywords with 85% visibility score',
                icon: 'utility:check'
            },
            {
                type: 'warning',
                title: 'Mobile Optimization Needed',
                description: 'Mobile page speed is 15% below optimal, affecting mobile search rankings',
                icon: 'utility:warning'
            },
            {
                type: 'positive',
                title: 'Backlink Quality Improving',
                description: 'Domain authority increased by 8 points this month',
                icon: 'utility:up'
            }
        ];
    }

    // Getter to determine if insights are provided
    get hasInsights() {
        return this.insights && this.insights.length > 0;
    }

    // Getter to get insights to display
    get displayInsights() {
        return this.hasInsights ? this.insights : this.defaultInsights;
    }
} 