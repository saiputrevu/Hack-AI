# AI Visibility Dashboard Project

A comprehensive Salesforce Lightning Web Components (LWC) dashboard for tracking and analyzing AI system visibility and mentions.

## Overview

The AI Visibility Dashboard provides businesses with insights into how AI systems (like ChatGPT, Google Bard, etc.) reference and mention their brand, products, and services. The dashboard helps organizations understand their AI visibility score, track mentions over time, analyze competitor performance, and identify actionable improvements.

## Features

### 🎯 Core Dashboard Components

1. **AI Visibility Score** - Overall visibility score with trend indicators
2. **Quick Wins Section** - Actionable recommendations for immediate improvements
3. **Key Metrics** - Total mentions, response rate, sentiment score
4. **Competitor Analysis** - Compare visibility against competitors
5. **Source Tracking** - Monitor which sources reference your business
6. **Page Performance** - Track which pages get the most AI mentions
7. **Site Mentions Analysis** - Analyze how AI systems reference your business
8. **Brand Sentiment** - Understand overall sentiment and areas for improvement
9. **AI Query Trends** - Track user queries mentioning your brand over time

### 🎨 Design Features

- **Responsive Design** - Works on desktop, tablet, and mobile devices
- **Lightning Design System** - Follows Salesforce SLDS patterns
- **Interactive Components** - Hover effects and smooth transitions
- **Accessible** - WCAG compliant design
- **Modern UI** - Clean, professional interface

## Components Structure

```
force-app/main/default/lwc/
├── aiDashboard/              # Main dashboard component
├── quickWinCard/            # Quick win action cards
├── metricCard/              # KPI metric cards
├── analysisCard/            # Analysis container cards
├── competitorList/          # Competitor ranking list
├── sourceList/              # Referenced sources list
├── pageList/                # Top performing pages list
├── siteMentionsAnalysis/    # AI question analysis
├── brandSentiment/          # Sentiment analysis
└── aiQueryTrends/           # Trend visualization
```

## Installation & Setup

### Prerequisites

- Salesforce DX CLI
- Node.js and npm
- A Salesforce org (Developer, Sandbox, or Production)

### Deployment

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd AI-Visibility-Dashboard-Project
   ```

2. **Authenticate with your Salesforce org:**
   ```bash
   sf org login web
   ```

3. **Deploy the components:**
   ```bash
   sf project deploy start
   ```

4. **Assign permissions (if needed):**
   ```bash
   sf org assign permsets --name AI_Dashboard_User
   ```

### Configuration

1. **Add the dashboard to a Lightning page:**
   - Navigate to Setup → Lightning App Builder
   - Create a new Lightning page
   - Add the "AI Dashboard" component
   - Save and activate the page

2. **Configure data sources:**
   - Update the `AiDashboardController.cls` to connect to your data sources
   - Configure external API endpoints for real-time data
   - Set up scheduled jobs for data refresh

## Usage

### Dashboard Sections

1. **Header Section**
   - Displays overall AI visibility score
   - Shows trend direction (positive/negative)
   - Filter controls for source and time period

2. **Quick Wins**
   - Actionable recommendations
   - Direct action buttons
   - Progress tracking

3. **Metrics Grid**
   - AI Visibility Score (85%)
   - Total Mentions (2,847)
   - Response Rate (67%)
   - Sentiment Score (4.2/5)

4. **Analysis Cards**
   - Competitor rankings
   - Top referenced sources
   - Best performing pages

5. **Detailed Analysis**
   - Site mentions analysis
   - Brand sentiment breakdown
   - Trend visualization

### Data Sources

The dashboard currently uses mock data. To integrate with real data sources:

1. **Update Apex Controller:**
   - Modify `AiDashboardController.cls`
   - Connect to external APIs
   - Implement data caching
   - Add error handling

2. **External Integrations:**
   - AI monitoring services
   - Social media APIs
   - Web analytics platforms
   - Custom data sources

## Customization

### Styling

The dashboard uses SLDS (Salesforce Lightning Design System) classes. To customize:

1. **Modify component CSS files**
2. **Update SLDS theme tokens**
3. **Add custom CSS variables**

### Adding New Components

1. **Create new LWC component:**
   ```bash
   sf lightning generate component myNewComponent
   ```

2. **Add to dashboard template**
3. **Update JavaScript controller**
4. **Add to Apex controller if needed**

### Data Integration

1. **External APIs:**
   - Add callout methods to Apex controller
   - Implement authentication
   - Add error handling and retry logic

2. **Custom Objects:**
   - Create custom objects for data storage
   - Add triggers for real-time updates
   - Implement batch processing

## Best Practices

### Performance

- Use `@AuraEnabled(cacheable=true)` for read-only data
- Implement lazy loading for large datasets
- Use pagination for long lists
- Optimize images and assets

### Security

- Follow Salesforce security best practices
- Implement proper field-level security
- Use sharing rules appropriately
- Validate all user inputs

### Accessibility

- Use semantic HTML elements
- Provide alt text for images
- Ensure keyboard navigation
- Test with screen readers

## Troubleshooting

### Common Issues

1. **Component not loading:**
   - Check browser console for errors
   - Verify component metadata
   - Check field-level security

2. **Data not displaying:**
   - Check Apex controller logs
   - Verify API permissions
   - Check data format

3. **Styling issues:**
   - Verify SLDS classes
   - Check CSS specificity
   - Test in different browsers

### Debug Mode

Enable debug mode for development:

```javascript
// In component JavaScript
console.log('Debug info:', this.data);
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check Salesforce documentation

## Roadmap

### Future Enhancements

- [ ] Real-time data integration
- [ ] Advanced charting capabilities
- [ ] Export functionality
- [ ] Mobile app version
- [ ] AI-powered insights
- [ ] Multi-language support
- [ ] Advanced filtering options
- [ ] Custom dashboard builder

---

**Built with ❤️ using Salesforce Lightning Web Components**
