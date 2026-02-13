# Market Trends - Ollama AI Integration Guide

## Current Status
✅ **Market Trends is working** - Currently using statistical analysis  
❌ **Ollama AI is NOT running** - AI-enhanced recommendations are disabled

## What's Happening Now
The market trends feature is displaying data using **statistical analysis only**. The backend is configured to use Ollama (LLaMA AI model) for enhanced recommendations, but since Ollama is not installed/running, it falls back to basic statistical recommendations.

## How to Enable Ollama AI

### Step 1: Install Ollama
1. Download Ollama from: https://ollama.com/download
2. Run the installer for Windows
3. Follow the installation wizard

### Step 2: Download the LLaMA Model
After installation, open a new terminal and run:
```bash
ollama pull llama3.2:3b
```

This downloads the LLaMA 3.2 3B model (configured in your `.env.local` file).

### Step 3: Start Ollama Service
Ollama should start automatically after installation. If not, run:
```bash
ollama serve
```

### Step 4: Verify Ollama is Running
Test if Ollama is accessible:
```bash
curl http://localhost:11434/api/tags
```

You should see a JSON response listing available models.

### Step 5: Restart Backend Server
After Ollama is running:
1. Stop the backend server (Ctrl+C in the terminal running `npm run server`)
2. Restart it: `npm run server`
3. The backend will now use Ollama for AI-enhanced recommendations

## What Changes When Ollama is Enabled

### Without Ollama (Current):
- Basic statistical analysis
- Generic recommendations based on price trends and volatility
- Example: "Based on current demand signals and stable pricing, Wheat shows strong market potential."

### With Ollama (Enhanced):
- AI-powered contextual analysis
- Farmer-friendly, actionable advice
- Considers multiple factors: demand, risk, seasonality, regional context
- More nuanced recommendations
- Example: "Wheat cultivation shows excellent potential this season with stable pricing and high demand. Consider allocating 60-70% of your land to wheat, keeping 30% for diversification with pulses to manage risk."

## Configuration
Your `.env.local` is already configured:
```
LLAMA_BASE_URL=http://localhost:11434
LLAMA_MODEL=llama3.2:3b
LLAMA_TIMEOUT_MS=60000
```

## Alternative: Use Without Ollama
If you don't want to install Ollama, the current statistical analysis will continue to work perfectly fine. The recommendations are based on:
- Real market data from Data.gov.in
- Price trend analysis
- Volatility indicators
- Demand signals

The statistical analysis is reliable and functional - Ollama just adds an extra layer of AI-powered insights.

## Troubleshooting

### Ollama Not Connecting
```bash
# Check if Ollama is running
netstat -ano | findstr :11434

# If not running, start it
ollama serve
```

### Model Not Found
```bash
# List available models
ollama list

# Pull the required model
ollama pull llama3.2:3b
```

### Backend Not Using Ollama
Check backend console logs for:
- "Sending request to LLaMA at: http://localhost:11434"
- "LLaMA AI recommendation generated successfully"

If you see "Cannot connect to Ollama", the service isn't running.

## System Requirements for Ollama
- **RAM**: Minimum 8GB (16GB recommended for llama3.2:3b)
- **Disk Space**: ~2GB for the model
- **OS**: Windows 10/11, macOS, or Linux

## Summary
Market Trends is **currently working** with statistical analysis. To enable AI-enhanced recommendations, you need to:
1. Install Ollama
2. Download llama3.2:3b model
3. Ensure Ollama is running on port 11434
4. Restart the backend server

The feature will work either way - Ollama just makes it smarter! 🧠
