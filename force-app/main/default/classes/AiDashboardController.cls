public with sharing class AiDashboardController {
    
    @AuraEnabled(cacheable=true)
    public static Map<String, Object> getDashboardData() {
        try {
            Map<String, Object> dashboardData = new Map<String, Object>();
            
            // Dashboard metadata
            Map<String, Object> dashboard = new Map<String, Object>();
            dashboard.put('title', 'AI Visibility Dashboard');
            dashboard.put('subtitle', 'Comprehensive visibility and performance insights');
            dashboard.put('lastUpdated', Datetime.now().format('yyyy-MM-dd\'T\'HH:mm:ss\'Z\''));
            dashboardData.put('dashboard', dashboard);
            
            // AI Visibility Score data
            Map<String, Object> aiVisibilityScore = new Map<String, Object>();
            aiVisibilityScore.put('mainScore', '92');
            aiVisibilityScore.put('contentQuality', '95%');
            aiVisibilityScore.put('technicalSeo', '88%');
            aiVisibilityScore.put('userExperience', '90%');
            aiVisibilityScore.put('brandAuthority', '85%');
            aiVisibilityScore.put('trendValue', '+7%');
            aiVisibilityScore.put('trendType', 'positive');
            
            List<Map<String, Object>> monthlyTrend = new List<Map<String, Object>>();
            monthlyTrend.add(new Map<String, Object>{'month' => 'Jan', 'value' => 75});
            monthlyTrend.add(new Map<String, Object>{'month' => 'Feb', 'value' => 82});
            monthlyTrend.add(new Map<String, Object>{'month' => 'Mar', 'value' => 78});
            monthlyTrend.add(new Map<String, Object>{'month' => 'Apr', 'value' => 85});
            monthlyTrend.add(new Map<String, Object>{'month' => 'May', 'value' => 88});
            monthlyTrend.add(new Map<String, Object>{'month' => 'Jun', 'value' => 92});
            aiVisibilityScore.put('monthlyTrend', monthlyTrend);
            
            dashboardData.put('aiVisibilityScore', aiVisibilityScore);
            
            // Metrics data
            Map<String, Object> metrics = new Map<String, Object>();
            
            Map<String, Object> totalMentions = new Map<String, Object>();
            totalMentions.put('value', '2,847');
            totalMentions.put('change', '+12%');
            totalMentions.put('changeType', 'positive');
            totalMentions.put('period', 'In January');
            metrics.put('totalMentions', totalMentions);
            
            Map<String, Object> responseRate = new Map<String, Object>();
            responseRate.put('value', '67%');
            responseRate.put('change', '-3%');
            responseRate.put('changeType', 'negative');
            responseRate.put('period', 'In January');
            metrics.put('responseRate', responseRate);
            
            Map<String, Object> sentimentScore = new Map<String, Object>();
            sentimentScore.put('value', '4.2/5');
            sentimentScore.put('badgeText', 'Positive trend');
            sentimentScore.put('badgeType', 'success');
            sentimentScore.put('period', 'In January');
            metrics.put('sentimentScore', sentimentScore);
            
            Map<String, Object> pagePerformance = new Map<String, Object>();
            pagePerformance.put('value', '89%');
            pagePerformance.put('change', '+8%');
            pagePerformance.put('changeType', 'positive');
            pagePerformance.put('period', 'In January');
            metrics.put('pagePerformance', pagePerformance);
            
            dashboardData.put('metrics', metrics);
            
            // Performance metrics
            Map<String, Object> performanceMetrics = new Map<String, Object>();
            performanceMetrics.put('searchImpressions', '1,247');
            performanceMetrics.put('clickThroughRate', '89%');
            performanceMetrics.put('averageLoadTime', '2.3s');
            performanceMetrics.put('bounceRate', '32%');
            dashboardData.put('performanceMetrics', performanceMetrics);
            
            // Insights data
            List<Map<String, Object>> insights = new List<Map<String, Object>>();
            insights.add(new Map<String, Object>{
                'type' => 'positive',
                'title' => 'Strong Content Performance',
                'description' => 'Your content is ranking well for target keywords with 85% visibility score',
                'icon' => 'utility:check'
            });
            insights.add(new Map<String, Object>{
                'type' => 'warning',
                'title' => 'Mobile Optimization Needed',
                'description' => 'Mobile page speed is 15% below optimal, affecting mobile search rankings',
                'icon' => 'utility:warning'
            });
            insights.add(new Map<String, Object>{
                'type' => 'positive',
                'title' => 'Backlink Quality Improving',
                'description' => 'Domain authority increased by 8 points this month',
                'icon' => 'utility:up'
            });
            dashboardData.put('insights', insights);
            
            // Recommendations data
            List<Map<String, Object>> recommendations = new List<Map<String, Object>>();
            recommendations.add(new Map<String, Object>{
                'priority' => 'high',
                'title' => 'Optimize Mobile Page Speed',
                'description' => 'Implement image compression and lazy loading to improve mobile performance',
                'impact' => '+15% Impact',
                'estimatedTime' => '2-3 hours'
            });
            recommendations.add(new Map<String, Object>{
                'priority' => 'medium',
                'title' => 'Add Schema Markup',
                'description' => 'Implement structured data for better search result appearance',
                'impact' => '+8% Impact',
                'estimatedTime' => '4-6 hours'
            });
            recommendations.add(new Map<String, Object>{
                'priority' => 'low',
                'title' => 'Update Meta Descriptions',
                'description' => 'Optimize meta descriptions for 25 underperforming pages',
                'impact' => '+3% Impact',
                'estimatedTime' => '1-2 hours'
            });
            dashboardData.put('recommendations', recommendations);
            
            // Competitors data
            List<Map<String, Object>> competitors = new List<Map<String, Object>>();
            competitors.add(new Map<String, Object>{
                'name' => 'Blue Bottle Coffee',
                'visibility' => 83,
                'rank' => 1
            });
            competitors.add(new Map<String, Object>{
                'name' => 'Stumptown Coffee',
                'visibility' => 78,
                'rank' => 2
            });
            competitors.add(new Map<String, Object>{
                'name' => 'Alpine Coffee',
                'visibility' => 72,
                'rank' => 3,
                'isCurrent' => true
            });
            dashboardData.put('competitors', competitors);
            
            // Sources data
            List<Map<String, Object>> sources = new List<Map<String, Object>>();
            sources.add(new Map<String, Object>{
                'url' => 'alpinecommerce-6c.my.site.com',
                'type' => 'Your website',
                'references' => 4
            });
            sources.add(new Map<String, Object>{
                'url' => 'bluebottlecoffee.com',
                'type' => 'Competitor site',
                'references' => 8
            });
            sources.add(new Map<String, Object>{
                'url' => 'foodandwine.com',
                'type' => 'Fashion magazine',
                'references' => 2
            });
            dashboardData.put('sources', sources);
            
            // Pages data
            List<Map<String, Object>> pages = new List<Map<String, Object>>();
            pages.add(new Map<String, Object>{
                'path' => '/coffee/single-origin',
                'mentions' => 120
            });
            pages.add(new Map<String, Object>{
                'path' => '/about-our-roastery',
                'mentions' => 98
            });
            pages.add(new Map<String, Object>{
                'path' => '/brewing-guides',
                'mentions' => 75
            });
            dashboardData.put('pages', pages);
            
            // AI Questions data
            List<Map<String, Object>> aiQuestions = new List<Map<String, Object>>();
            aiQuestions.add(new Map<String, Object>{
                'question' => 'Where can I find freshly roasted single-origin coffee?',
                'mentions' => '8/10 AI responses',
                'status' => 'mentioned'
            });
            aiQuestions.add(new Map<String, Object>{
                'question' => 'Which coffee roasters have sustainable sourcing practices?',
                'mentions' => '7/10 AI responses',
                'status' => 'mentioned'
            });
            aiQuestions.add(new Map<String, Object>{
                'question' => 'Are there any local coffee shops with good espresso blends?',
                'mentions' => '2/10 AI responses',
                'status' => 'low'
            });
            aiQuestions.add(new Map<String, Object>{
                'question' => 'Where can I find organic cold brew coffee online?',
                'mentions' => '0/10 AI responses',
                'status' => 'no-mention'
            });
            aiQuestions.add(new Map<String, Object>{
                'question' => 'Can you suggest a place to find specialty coffee equipment?',
                'mentions' => '0/10 AI responses',
                'status' => 'no-mention'
            });
            dashboardData.put('aiQuestions', aiQuestions);
            
            // Chart data
            Map<String, Object> chartData = new Map<String, Object>();
            chartData.put('labels', new List<String>{'January', 'February', 'March', 'April', 'May', 'June'});
            
            List<Map<String, Object>> datasets = new List<Map<String, Object>>();
            datasets.add(new Map<String, Object>{
                'label' => 'Total Mentions',
                'data' => new List<Integer>{450, 520, 480, 600, 580, 650},
                'borderColor' => '#4992fe',
                'backgroundColor' => 'rgba(73, 146, 254, 0.1)'
            });
            datasets.add(new Map<String, Object>{
                'label' => 'Positive Mentions',
                'data' => new List<Integer>{380, 440, 400, 520, 500, 580},
                'borderColor' => '#06a59a',
                'backgroundColor' => 'rgba(6, 165, 154, 0.1)'
            });
            chartData.put('datasets', datasets);
            dashboardData.put('chartData', chartData);
            
            return dashboardData;
            
        } catch (Exception e) {
            throw new AuraHandledException('Error retrieving dashboard data: ' + e.getMessage());
        }
    }
    
    @AuraEnabled
    public static void logQuickWinAction(String title, String action) {
        try {
            // Log the quick win action - could be stored in a custom object
            System.debug('Quick Win Action: ' + title + ' - ' + action);
        } catch (Exception e) {
            throw new AuraHandledException('Error logging quick win action: ' + e.getMessage());
        }
    }
} 