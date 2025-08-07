import { LightningElement, api } from 'lwc';

export default class QuickWinCard extends LightningElement {
    @api title;
    @api description;
    @api actionLabel;
    @api priority = 'medium';

    handleActionClick() {
        this.dispatchEvent(new CustomEvent('quickwinaction', {
            detail: {
                title: this.title,
                action: this.actionLabel,
                priority: this.priority
            }
        }));
    }
} 