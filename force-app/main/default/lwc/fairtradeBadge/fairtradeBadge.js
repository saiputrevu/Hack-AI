import { LightningElement, api } from 'lwc';

export default class FairtradeBadge extends LightningElement {
    @api badgeText = '';
    @api badgeColor = '#4CAF50';

    get badgeStyle() {
        return `background: linear-gradient(135deg, ${this.badgeColor} 0%, ${this.getDarkerColor(this.badgeColor)} 100%); border-color: ${this.badgeColor};`;
    }

    getDarkerColor(color) {
        // Simple function to get a darker shade of the color
        const hex = color.replace('#', '');
        const r = parseInt(hex.substr(0, 2), 16);
        const g = parseInt(hex.substr(2, 2), 16);
        const b = parseInt(hex.substr(4, 2), 16);
        
        const darkerR = Math.max(0, r - 20);
        const darkerG = Math.max(0, g - 20);
        const darkerB = Math.max(0, b - 20);
        
        return `#${darkerR.toString(16).padStart(2, '0')}${darkerG.toString(16).padStart(2, '0')}${darkerB.toString(16).padStart(2, '0')}`;
    }
} 