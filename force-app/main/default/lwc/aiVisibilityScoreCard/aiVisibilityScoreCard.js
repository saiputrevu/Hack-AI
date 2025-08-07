import { LightningElement, api } from 'lwc';

export default class AiVisibilityScoreCard extends LightningElement {
    @api score = '92';
    @api contentQuality = '95%';
    @api technicalSeo = '88%';
    @api userExperience = '90%';
    @api brandAuthority = '85%';
    @api trendValue = '+7%';
    @api trendType = 'positive';

    // Computed properties
    get contentQualityValue() {
        return parseInt(this.contentQuality.replace('%', ''));
    }

    get technicalSeoValue() {
        return parseInt(this.technicalSeo.replace('%', ''));
    }

    get userExperienceValue() {
        return parseInt(this.userExperience.replace('%', ''));
    }

    get brandAuthorityValue() {
        return parseInt(this.brandAuthority.replace('%', ''));
    }

    get trendClass() {
        return `trend-badge ${this.trendType}`;
    }

    get performanceLevel() {
        const scoreNum = parseInt(this.score);
        if (scoreNum >= 90) return 'excellently';
        if (scoreNum >= 80) return 'very well';
        if (scoreNum >= 70) return 'well';
        if (scoreNum >= 60) return 'adequately';
        return 'poorly';
    }

    get scoreDescription() {
        const scoreNum = parseInt(this.score);
        if (scoreNum >= 90) {
            return 'Your content is highly visible to AI systems and search engines.';
        } else if (scoreNum >= 80) {
            return 'Your content performs well but has room for improvement.';
        } else if (scoreNum >= 70) {
            return 'Your content is visible but needs optimization for better performance.';
        } else if (scoreNum >= 60) {
            return 'Your content needs significant improvements for better AI visibility.';
        } else {
            return 'Your content requires immediate attention to improve AI visibility.';
        }
    }

    // Event handlers
    handleViewReport() {
        this.dispatchEvent(new CustomEvent('viewreport', {
            detail: {
                score: this.score,
                breakdown: {
                    contentQuality: this.contentQuality,
                    technicalSeo: this.technicalSeo,
                    userExperience: this.userExperience,
                    brandAuthority: this.brandAuthority
                }
            }
        }));
    }

    handleOptimize() {
        this.dispatchEvent(new CustomEvent('optimize', {
            detail: {
                score: this.score,
                recommendations: this.getOptimizationRecommendations()
            }
        }));
    }

    getOptimizationRecommendations() {
        const recommendations = [];
        
        if (this.contentQualityValue < 90) {
            recommendations.push({
                priority: 'high',
                title: 'Improve Content Quality',
                description: 'Enhance content depth and relevance for better AI understanding'
            });
        }
        
        if (this.technicalSeoValue < 90) {
            recommendations.push({
                priority: 'high',
                title: 'Optimize Technical SEO',
                description: 'Improve page speed, mobile optimization, and structured data'
            });
        }
        
        if (this.userExperienceValue < 90) {
            recommendations.push({
                priority: 'medium',
                title: 'Enhance User Experience',
                description: 'Improve navigation, readability, and engagement metrics'
            });
        }
        
        if (this.brandAuthorityValue < 90) {
            recommendations.push({
                priority: 'medium',
                title: 'Build Brand Authority',
                description: 'Increase backlinks, mentions, and brand recognition'
            });
        }
        
        return recommendations;
    }
} 