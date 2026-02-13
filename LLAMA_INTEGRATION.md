# LLaMA AI Integration for Market Trends

## Overview
AgroVision now uses **LLaMA 3.2** (1B parameter model) running locally via **Ollama** for AI-powered market analysis and farmer recommendations.

## Why LLaMA Instead of Gemini?
- ✅ **Free & Local**: No API costs, runs entirely on your machine
- ✅ **Privacy**: Market data never leaves your system
- ✅ **Fast**: Low latency since it's local
- ✅ **Offline**: Works without internet connection
- ✅ **Customizable**: Can fine-tune the model for agricultural domain

## Configuration

### Environment Variables (.env.local)
```env
LLAMA_PROVIDER=ollama
LLAMA_BASE_URL=http://localhost:11434
LLAMA_MODEL=llama3.2:1b
LLAMA_TIMEOUT_MS=60000
```

### Prerequisites
1. **Ollama must be installed and running**
   ```bash
   # Check if Ollama is running
   ollama list
   
   # If not running, start it
   ollama serve
   ```

2. **LLaMA model must be pulled**
   ```bash
   # You already have llama3.2:1b
   ollama list
   
   # To upgrade to 3b model (optional, better quality):
   ollama pull llama3.2:3b
   # Then update LLAMA_MODEL in .env.local to llama3.2:3b
   ```

## How It Works

### 1. Data Flow
```
Market Data (Data.gov.in) 
  → Statistical Analysis (backend/server.js)
  → LLaMA AI Enhancement (backend/ai_service.js)
  → Farmer-Friendly Recommendations
  → Frontend Display
```

### 2. AI Service (backend/ai_service.js)
- Receives statistical analysis (demand signals, volatility indicators)
- Constructs a prompt with market context
- Sends to local LLaMA via Ollama API
- Returns farmer-friendly advisory (2-3 sentences)

### 3. Fallback Behavior
If LLaMA is unavailable:
- System falls back to statistical recommendations
- No errors shown to user
- Console logs warning message

## Testing

### Test LLaMA Integration
```bash
# Test if Ollama is responding
curl http://localhost:11434/api/tags

# Test AI service directly
node -e "import('./backend/ai_service.js').then(m => m.getAIContextualAnalysis([], {demandSignals: [{commodity: 'Onion', level: 'High'}], volatilityIndicators: [{commodity: 'Wheat', riskLevel: 'High'}], recommendation: 'Test'})).then(console.log)"
```

### Check Backend Logs
When market data is fetched, you should see:
```
Fetching market data from Data.gov.in
Sending request to LLaMA at: http://localhost:11434
LLaMA AI recommendation generated successfully
```

## Performance

### Model Comparison
| Model | Size | Speed | Quality | Recommended For |
|-------|------|-------|---------|-----------------|
| llama3.2:1b | 1.3 GB | Very Fast | Good | Development, Quick Testing |
| llama3.2:3b | 2.0 GB | Fast | Better | Production, Better Insights |
| llama3.1:8b | 4.7 GB | Moderate | Best | High-Quality Analysis |

### Current Setup
- **Model**: llama3.2:1b
- **Response Time**: ~1-3 seconds
- **Memory Usage**: ~2 GB RAM

## Troubleshooting

### "Cannot connect to Ollama"
```bash
# Start Ollama service
ollama serve

# Or on Windows, Ollama should auto-start
# Check if it's running:
curl http://localhost:11434/api/tags
```

### "Model not found"
```bash
# Pull the model
ollama pull llama3.2:1b

# Verify it's installed
ollama list
```

### Slow Responses
- Consider using a smaller model (1b instead of 3b)
- Reduce LLAMA_TIMEOUT_MS in .env.local
- Check system resources (CPU/RAM usage)

## API Endpoint

### Request Format (Ollama API)
```json
POST http://localhost:11434/api/generate
{
  "model": "llama3.2:1b",
  "prompt": "Agricultural market analysis prompt...",
  "stream": false,
  "options": {
    "temperature": 0.7,
    "top_p": 0.9,
    "max_tokens": 200
  }
}
```

### Response Format
```json
{
  "model": "llama3.2:1b",
  "response": "Based on current market trends, farmers should consider planting Onion due to high demand...",
  "done": true
}
```

## Future Enhancements

1. **Fine-tuning**: Train LLaMA on Indian agricultural data
2. **Caching**: Cache similar recommendations to reduce API calls
3. **Multi-language**: Generate recommendations in Hindi, Tamil, etc.
4. **Seasonal Context**: Include monsoon, harvest season data
5. **Price Predictions**: Use LLaMA for price forecasting

## Resources

- [Ollama Documentation](https://ollama.ai/docs)
- [LLaMA 3.2 Model Card](https://ollama.ai/library/llama3.2)
- [Ollama API Reference](https://github.com/ollama/ollama/blob/main/docs/api.md)
