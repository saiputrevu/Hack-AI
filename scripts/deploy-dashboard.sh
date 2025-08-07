#!/bin/bash

# AI Visibility Dashboard Deployment Script
# This script deploys all components needed for the AI Visibility Dashboard

echo "🚀 Starting AI Visibility Dashboard Deployment..."

# Set the target org (update this to your org alias)
TARGET_ORG="your-org-alias"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Check if SFDX CLI is installed
if ! command -v sfdx &> /dev/null; then
    print_error "SFDX CLI is not installed. Please install it first."
    exit 1
fi

# Check if we're in the right directory
if [ ! -f "sfdx-project.json" ]; then
    print_error "Please run this script from the project root directory."
    exit 1
fi

print_status "Checking SFDX authentication..."
if ! sfdx force:auth:list --json | grep -q "active"; then
    print_warning "No active SFDX authentication found. Please run 'sfdx force:auth:web:login' first."
    exit 1
fi

print_status "Deploying Apex Controller..."
if sfdx force:source:deploy -p force-app/main/default/classes/AiDashboardController.cls -u $TARGET_ORG; then
    print_status "Apex Controller deployed successfully"
else
    print_error "Failed to deploy Apex Controller"
    exit 1
fi

print_status "Deploying Static Resources..."
if sfdx force:source:deploy -p force-app/main/default/staticresources/ -u $TARGET_ORG; then
    print_status "Static Resources deployed successfully"
else
    print_error "Failed to deploy Static Resources"
    exit 1
fi

print_status "Deploying LWC Components..."
if sfdx force:source:deploy -p force-app/main/default/lwc/ -u $TARGET_ORG; then
    print_status "LWC Components deployed successfully"
else
    print_error "Failed to deploy LWC Components"
    exit 1
fi

print_status "Running Apex Tests..."
if sfdx force:apex:test:run -n AiDashboardControllerTest -u $TARGET_ORG --wait 10; then
    print_status "Apex tests passed"
else
    print_warning "Apex tests failed or no tests found"
fi

print_status "Deployment completed successfully! 🎉"

echo ""
echo "📋 Next Steps:"
echo "1. Navigate to Setup → Lightning App Builder"
echo "2. Create a new Lightning Page or edit existing"
echo "3. Add the 'aiVisibilityDashboard' component"
echo "4. Save and activate the page"
echo ""
echo "🔧 Configuration:"
echo "- Update the TARGET_ORG variable in this script to your org alias"
echo "- Ensure you have the necessary permissions in your org"
echo "- Test the dashboard in different user contexts"
echo ""
echo "📚 Documentation:"
echo "- See README_AI_Visibility_Dashboard.md for detailed setup instructions"
echo "- Check component-specific README files for customization options"
echo ""
echo "🆘 Troubleshooting:"
echo "- Run 'sfdx force:source:deploy:report' to check deployment status"
echo "- Check the browser console for any JavaScript errors"
echo "- Verify the Apex controller is accessible to your user profile" 