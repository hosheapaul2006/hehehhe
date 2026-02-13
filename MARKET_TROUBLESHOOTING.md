# Market Intelligence Troubleshooting Guide

## Issue: Market Intelligence Not Showing Data

### Changes Applied:
1. ✅ **Auto-fetch on view switch** - Market data now fetches automatically every time you switch to Market Trends
2. ✅ **Enhanced logging** - Added detailed console logs to track data flow
3. ✅ **Removed caching** - Data fetches fresh every time instead of using cached data

### How to Test:

#### Step 1: Open Browser Console
1. Open your browser (where http://localhost:4200 is running)
2. Press **F12** to open Developer Tools
3. Click on the **Console** tab

#### Step 2: Navigate to Market Trends
1. Click on the **"Market Trends"** button in the navigation
2. Watch the console for these messages:

**Expected Console Output:**
```
[Market Trends] Switching to market trends view, fetching data...
[Market Trends] Fetching market data...
[Market Trends] ✓ Market Data received successfully!
[Market Trends] Full data object: {timestamp: "...", commodities: Array(500), analysis: {...}}
[Market Trends] Analysis object: {demandSignals: Array(5), volatilityIndicators: Array(6), ...}
[Market Trends] Demand Signals: [{commodity: "Wheat", level: "High", ...}, ...]
[Market Trends] Volatility Indicators: [{commodity: "Tomatoes", riskLevel: "High", ...}, ...]
[Market Trends] Recommendation: "Based on current demand signals..."
[Market Trends] Commodities count: 500
[Market Trends] ✓ Data set in signal, loading complete
```

#### Step 3: Check for Errors

**If you see an error like:**
```
[Market Trends] ✗ Failed to fetch market data: HttpErrorResponse
[Market Trends] Error details: Http failure response for http://localhost:5000/api/market-data: 0 Unknown Error
```

**This means:** Backend server is not responding

**Solution:**
1. Check if backend is running: Look for the terminal running `npm run server`
2. If not running, start it: `npm run server`
3. Verify backend is accessible: Open http://localhost:5000/api/market-data in browser

**If you see:**
```
[Market Trends] ✗ Failed to fetch market data: HttpErrorResponse
[Market Trends] Error details: undefined 500
```

**This means:** Backend is running but API call failed

**Solution:**
1. Check backend terminal for error messages
2. Verify .env.local has DATA_GOV_IN_API_KEY set
3. Check internet connection (API calls external data.gov.in)

### Common Issues & Solutions:

#### Issue 1: Loading Spinner Stuck
**Symptom:** Page shows "Loading market data..." forever

**Check:**
- Browser console for errors
- Backend terminal for errors
- Network tab in DevTools (F12 → Network) - look for failed requests

**Solution:**
- Restart backend server
- Check if http://localhost:5000/api/market-data returns data in browser

#### Issue 2: "No demand data available"
**Symptom:** Cards show "No demand data available" or "No volatility data available"

**Check Console For:**
```
[Market Trends] Demand Signals: undefined
[Market Trends] Volatility Indicators: undefined
```

**This means:** Data structure is wrong

**Solution:**
- Check backend response format
- Verify backend is returning `analysis.demandSignals` and `analysis.volatilityIndicators`

#### Issue 3: CORS Error
**Symptom:** Console shows "CORS policy" error

**Solution:**
Backend already has CORS enabled, but if you see this:
1. Verify backend server.js has `app.use(cors());`
2. Restart backend server

### Manual Testing:

#### Test Backend Directly:
```powershell
# Test if backend is running
Invoke-WebRequest -Uri 'http://localhost:5000/api/market-data' -UseBasicParsing

# Should return JSON with commodities and analysis
```

#### Test Frontend Service:
1. Open browser console
2. Type:
```javascript
// This should trigger the fetch
window.location.reload();
// Then click Market Trends button
```

### Verification Checklist:

- [ ] Backend server is running (`npm run server`)
- [ ] Frontend is running (`npm run dev`)
- [ ] Browser is open to http://localhost:4200
- [ ] Clicked on "Market Trends" navigation button
- [ ] Checked browser console (F12) for logs
- [ ] Backend terminal shows no errors
- [ ] .env.local has DATA_GOV_IN_API_KEY configured

### Expected UI After Fix:

When working correctly, you should see:

1. **Crop Demand Signals Card**
   - List of 3-5 crops with trend indicators (↑ High, → Stable, etc.)
   - Progress bars showing demand percentage

2. **Price Volatility Indicator Card**
   - List of crops with risk levels (High/Medium/Low)
   - Color-coded indicators (red/amber/green)

3. **AI Forecast Status Card**
   - Model training percentage (~94%)
   - Live data status
   - Data points count

4. **AI-Powered Farming Advisory**
   - Large card at bottom with recommendation text
   - Example: "Based on current demand signals and stable pricing, Wheat shows strong market potential..."

### Next Steps:

1. **Refresh your browser** (Ctrl+R or F5)
2. **Click "Market Trends"** in the navigation
3. **Open Console** (F12) and check for the detailed logs
4. **Report back** what you see in the console

The enhanced logging will help us identify exactly where the issue is!
