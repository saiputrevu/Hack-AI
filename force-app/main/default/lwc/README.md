# Dashboard_Vidhi LWC Components

This directory contains Lightning Web Components (LWC) for the Dashboard_Vidhi page, built using Figma MCP server design specifications.

## Components Overview

### Main Component
- **dashboardVidhi**: The main dashboard container component that orchestrates all other components

### Metric Components
- **metricCard**: Reusable metric card component with support for:
  - Title and period display
  - Value display
  - Change indicators (positive/negative)
  - Badge support
  - Dropdown functionality

### Card Components
- **competitorsCard**: Displays competitor visibility scores
- **sourcesCard**: Shows top referenced sources
- **pagesCard**: Lists top performing pages

### Analysis Components
- **mentionsAnalysis**: Site mentions analysis with question tracking
- **sentimentAnalysis**: Brand sentiment analysis with strengths/improvements breakdown
- **queryTrends**: AI query trends with chart visualization

## Design Features

### Responsive Layout
- Flex-based layout that scales proportionally to viewport
- Responsive breakpoints for different screen sizes
- Mobile-first approach with progressive enhancement

### SLDS Integration
- Leverages Salesforce Lightning Design System (SLDS) components
- Consistent styling with SLDS design tokens
- Uses lightning-base components where possible

### Color Scheme
- Primary: #4992fe (Electric Blue)
- Success: #056764 (Teal)
- Warning: #8c4b02 (Orange)
- Error: #b60554 (Red)
- Neutral: #5c5c5c (Gray)

### Typography
- Font Family: SF Pro (with fallbacks)
- Consistent font weights and sizes
- Proper line heights for readability

## Usage

### Deploy to Salesforce
1. Deploy the components to your Salesforce org
2. Add the `dashboardVidhi` component to a Lightning page
3. The component will automatically load all child components

### Customization
- Modify the CSS files to adjust styling
- Update the JavaScript files to add functionality
- Extend the components with additional features as needed

## File Structure
```
lwc/
├── dashboardVidhi/
│   ├── dashboardVidhi.html
│   ├── dashboardVidhi.js
│   ├── dashboardVidhi.css
│   └── dashboardVidhi.js-meta.xml
├── metricCard/
│   ├── metricCard.html
│   ├── metricCard.js
│   ├── metricCard.css
│   └── metricCard.js-meta.xml
├── competitorsCard/
│   ├── competitorsCard.html
│   ├── competitorsCard.js
│   ├── competitorsCard.css
│   └── competitorsCard.js-meta.xml
├── sourcesCard/
│   ├── sourcesCard.html
│   ├── sourcesCard.js
│   ├── sourcesCard.css
│   └── sourcesCard.js-meta.xml
├── pagesCard/
│   ├── pagesCard.html
│   ├── pagesCard.js
│   ├── pagesCard.css
│   └── pagesCard.js-meta.xml
├── mentionsAnalysis/
│   ├── mentionsAnalysis.html
│   ├── mentionsAnalysis.js
│   ├── mentionsAnalysis.css
│   └── mentionsAnalysis.js-meta.xml
├── sentimentAnalysis/
│   ├── sentimentAnalysis.html
│   ├── sentimentAnalysis.js
│   ├── sentimentAnalysis.css
│   └── sentimentAnalysis.js-meta.xml
├── queryTrends/
│   ├── queryTrends.html
│   ├── queryTrends.js
│   ├── queryTrends.css
│   └── queryTrends.js-meta.xml
└── README.md
```

## Browser Support
- Modern browsers with ES6+ support
- Lightning Experience compatibility
- Mobile responsive design

## Performance Considerations
- Components are lightweight and optimized
- CSS uses efficient selectors
- Minimal JavaScript for better performance
- Responsive images and icons

## Future Enhancements
- Add real-time data integration
- Implement charting libraries for better visualizations
- Add interactive features and animations
- Extend with additional analytics capabilities 