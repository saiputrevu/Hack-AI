# AI Visibility Dashboard

A comprehensive Lightning Web Components (LWC) dashboard for monitoring and analyzing AI visibility metrics, built using Figma MCP server design specifications and leveraging Lightning base components.

## Overview

The AI Visibility Dashboard provides a complete view of how your content performs in AI-powered search engines and conversational AI systems. It includes metrics, insights, recommendations, and actionable items to improve your AI visibility score.

## Architecture

### Main Components

1. **aiVisibilityDashboard** - The main dashboard container component
2. **aiVisibilityScoreCard** - Displays the main AI visibility score with detailed breakdown
3. **aiVisibilityInsights** - Shows key insights and recommendations
4. **metricCard** - Reusable metric display component
5. **competitorsCard** - Competitor analysis and comparison
6. **sourcesCard** - Top referenced sources analysis
7. **pagesCard** - Top performing pages
8. **mentionsAnalysis** - Site mentions analysis
9. **sentimentAnalysis** - Brand sentiment analysis
10. **queryTrends** - AI query trends visualization
11. **quickWinCard** - Quick wins and actionable items

### Data Flow

```
Apex Controller (AiDashboardController)
    ↓
Main Dashboard Component (aiVisibilityDashboard)
    ↓
Child Components (Score Card, Metrics, Insights, etc.)
```

## Features

### 🎯 AI Visibility Score
- Overall visibility score (0-100)
- Detailed breakdown by category:
  - Content Quality
  - Technical SEO
  - User Experience
  - Brand Authority
- Trend indicators and performance levels

### 📊 Key Metrics
- Total Mentions
- Response Rate
- Sentiment Score
- Page Performance
- Search Impressions
- Click Through Rate
- Average Load Time
- Bounce Rate

### 🔍 Analysis Components
- **Competitors Analysis**: Compare your visibility against competitors
- **Sources Analysis**: Track where your brand is mentioned
- **Pages Analysis**: Identify top-performing content
- **Mentions Analysis**: Monitor brand mentions and AI responses
- **Sentiment Analysis**: Track brand sentiment trends
- **Query Trends**: Visualize AI query patterns

### 💡 Insights & Recommendations
- Actionable insights with priority levels
- Detailed recommendations with impact estimates
- Quick wins for immediate improvements
- Time estimates for implementation

## Design System

### Color Palette
- **Primary**: #4992fe (Electric Blue)
- **Success**: #056764 (Teal)
- **Warning**: #8c4b02 (Orange)
- **Error**: #b60554 (Red)
- **Neutral**: #5c5c5c (Gray)

### Typography
- Font Family: SF Pro (with fallbacks)
- Consistent font weights and sizes
- Proper line heights for readability

### Components
- Leverages Salesforce Lightning Design System (SLDS)
- Uses lightning-base components extensively
- Responsive design with mobile-first approach
- Consistent spacing and layout patterns

## Installation & Setup

### Prerequisites
- Salesforce org with API version 64.0+
- Lightning Experience enabled
- Appropriate permissions to create and deploy components

### Deployment Steps

1. **Deploy Components**
   ```bash
   sfdx force:source:deploy -p force-app/main/default/lwc/
   ```

2. **Deploy Apex Controller**
   ```bash
   sfdx force:source:deploy -p force-app/main/default/classes/
   ```

3. **Deploy Static Resources**
   ```bash
   sfdx force:source:deploy -p force-app/main/default/staticresources/
   ```

### Adding to Lightning Pages

1. Navigate to Setup → Lightning App Builder
2. Create a new Lightning Page or edit existing
3. Add the `aiVisibilityDashboard` component
4. Configure component properties as needed
5. Save and activate the page

## Component Configuration

### aiVisibilityDashboard Properties
- `title`: Dashboard title (default: "AI Visibility Dashboard")
- `showHeader`: Show/hide dashboard header (default: true)
- `enableRefresh`: Enable refresh functionality (default: true)
- `enableExport`: Enable export functionality (default: true)

### Data Sources
The dashboard uses the `AiDashboardController` Apex class to retrieve data. In a production environment, you would:

1. Connect to external APIs for real-time data
2. Store historical data in custom objects
3. Implement caching strategies for performance
4. Add user-specific data filtering

## Customization

### Adding New Metrics
1. Update the Apex controller to include new metric data
2. Add new metric cards to the dashboard template
3. Update the JavaScript controller to handle new data
4. Add appropriate styling for new components

### Styling Customization
- Modify CSS files in each component directory
- Use SLDS design tokens for consistency
- Follow the established color palette and typography
- Ensure responsive design for all screen sizes

### Data Integration
- Replace mock data in `AiDashboardController` with real API calls
- Implement data caching for better performance
- Add user authentication and data filtering
- Set up scheduled data refresh

## Performance Considerations

### Optimization Tips
- Use `@wire` decorators for reactive data loading
- Implement proper error handling
- Cache static data where appropriate
- Use lazy loading for heavy components
- Optimize images and assets

### Best Practices
- Follow LWC best practices for component development
- Use SLDS components for consistency
- Implement proper accessibility features
- Test across different devices and screen sizes
- Monitor component performance

## Troubleshooting

### Common Issues

1. **Component Not Loading**
   - Check API version compatibility
   - Verify component deployment
   - Check browser console for errors

2. **Data Not Displaying**
   - Verify Apex controller deployment
   - Check wire service implementation
   - Review data structure in controller

3. **Styling Issues**
   - Ensure SLDS is properly loaded
   - Check CSS specificity conflicts
   - Verify responsive breakpoints

### Debug Mode
Enable debug mode by adding `?debug=1` to the URL when viewing the dashboard in Salesforce.

## Future Enhancements

### Planned Features
- Real-time data updates
- Advanced charting capabilities
- Export functionality for reports
- User-specific dashboards
- Integration with external analytics tools
- AI-powered recommendations

### Roadmap
- Q1: Real-time data integration
- Q2: Advanced analytics and reporting
- Q3: Mobile app integration
- Q4: AI-powered insights and automation

## Support

For issues or questions:
1. Check the troubleshooting section above
2. Review Salesforce LWC documentation
3. Consult the component-specific README files
4. Contact the development team

## Contributing

When contributing to this project:
1. Follow the established coding standards
2. Use the existing design system
3. Test components across different devices
4. Update documentation for new features
5. Ensure backward compatibility

## License

This project is licensed under the MIT License - see the LICENSE file for details. 