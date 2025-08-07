import { LightningElement, api } from 'lwc';

export default class MetricCard extends LightningElement {
    @api title;
    @api value;
    @api change;
    @api changeLabel;
    @api changeType;
    @api period;
    @api badgeText;
    @api badgeType;

    get showChange() {
        return this.change && this.changeLabel;
    }

    get showBadge() {
        return this.badgeText;
    }

    get changeClass() {
        return `change-value ${this.changeType === 'positive' ? 'positive' : 'negative'}`;
    }

    get badgeClass() {
        return `badge-${this.badgeType}`;
    }
} 