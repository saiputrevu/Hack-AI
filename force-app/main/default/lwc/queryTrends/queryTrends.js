import { LightningElement, track } from 'lwc';

export default class QueryTrends extends LightningElement {
    @track chartData = {
        months: ['January', 'February', 'March', 'April', 'May', 'June'],
        totalMentions: [320, 380, 420, 450, 480, 520],
        positiveMentions: [256, 304, 336, 360, 384, 416],
        maxValue: 600
    };

    get chartHeight() {
        return 270;
    }

    get chartWidth() {
        return 600;
    }

    get totalMentionsPath() {
        return this.generateLinePath(this.chartData.totalMentions, 'total');
    }

    get positiveMentionsPath() {
        return this.generateLinePath(this.chartData.positiveMentions, 'positive');
    }

    generateLinePath(data, type) {
        const width = this.chartWidth - 80; // Account for margins
        const height = this.chartHeight - 60; // Account for margins
        const maxValue = this.chartData.maxValue;
        
        const points = data.map((value, index) => {
            const x = (index / (data.length - 1)) * width + 40; // 40px left margin
            const y = height - (value / maxValue) * height + 30; // 30px top margin
            return `${x},${y}`;
        });

        return `M ${points.join(' L ')}`;
    }

    get chartPoints() {
        return this.chartData.months.map((month, index) => {
            const totalValue = this.chartData.totalMentions[index];
            const positiveValue = this.chartData.positiveMentions[index];
            const width = this.chartWidth - 80;
            const height = this.chartHeight - 60;
            const maxValue = this.chartData.maxValue;
            
            const x = (index / (this.chartData.months.length - 1)) * width + 40;
            const totalY = height - (totalValue / maxValue) * height + 30;
            const positiveY = height - (positiveValue / maxValue) * height + 30;
            
            return {
                month,
                totalValue,
                positiveValue,
                x,
                totalY,
                positiveY
            };
        });
    }

    get yAxisLabels() {
        const labels = [];
        const maxValue = this.chartData.maxValue;
        const step = maxValue / 5;
        
        for (let i = 5; i >= 1; i--) {
            labels.push({
                value: i * step,
                y: (i / 5) * (this.chartHeight - 60) + 30
            });
        }
        
        return labels;
    }
} 