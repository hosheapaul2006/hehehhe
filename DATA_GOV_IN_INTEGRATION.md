# Data.gov.in API Integration

## Overview
Integrated real agricultural market data from Data.gov.in into the Market Trends section using the AGMARKNET API for commodity prices.

## API Configuration

### Environment Variable
Added to `.env.local`:
```
DATA_GOV_IN_API_KEY=579b464db66ec23bdd0000011b9500d7140542ca438f67520a363398
```

### API Endpoint
**Data Source**: AGMARKNET (Agricultural Marketing Information Network)
**Resource ID**: `9ef84268-d588-465a-a308-a864a43d0070`
**Base URL**: `https://api.data.gov.in/resource/`

## Backend Implementation

### New Endpoint: `/api/market-data`
**File**: `backend/server.js`

**Features**:
- Fetches agricultural commodity prices from Data.gov.in
- Returns structured market data with timestamp
- Includes summary information (total records, data source)
- Error handling for API failures

**Response Structure**:
```json
{
  "timestamp": "2026-02-05T16:10:50.000Z",
  "commodities": [
    {
      "commodity": "Wheat",
      "market": "Delhi",
      "arrival_date": "2026-02-05",
      "min_price": "2000",
      "max_price": "2200",
      "modal_price": "2100"
    }
    // ... more records
  ],
  "summary": {
    "totalRecords": 100,
    "source": "AGMARKNET - Data.gov.in"
  }
}
```

## Frontend Implementation

### New Service: `MarketDataService`
**File**: `src/app/services/market-data.service.ts`

**Methods**:
- `getMarketTrends()`: Fetches market data from backend API

### App Component Updates
**File**: `src/app.component.ts`

**New State**:
- `marketData` signal: Stores fetched market data
- `marketDataError` signal: Stores error messages
- `marketDataService`: Injected service instance

**New Methods**:
- `fetchMarketData()`: Fetches data from API
- Updated `switchView()`: Auto-fetches data when switching to market-trends view

## Data Flow

```
User Clicks "Market Trends"
    ↓
switchView('market-trends')
    ↓
fetchMarketData()
    ↓
MarketDataService.getMarketTrends()
    ↓
Backend: GET /api/market-data
    ↓
Data.gov.in API (AGMARKNET)
    ↓
Process & Structure Data
    ↓
Return to Frontend
    ↓
Update marketData Signal
    ↓
UI Updates with Real Data
```

## Data Available

### AGMARKNET Dataset
The API provides access to:
- **Commodity Prices**: Daily market prices for agricultural commodities
- **Market Information**: Data from mandis (markets) across India
- **Price Trends**: Min, max, and modal (most common) prices
- **Arrival Data**: Quantity of commodities arriving at markets
- **Regional Data**: Market-specific information

### Typical Data Fields
- `commodity`: Name of the agricultural product
- `market`: Market/mandi name
- `state`: State where market is located
- `district`: District information
- `arrival_date`: Date of data collection
- `min_price`: Minimum price (₹/quintal)
- `max_price`: Maximum price (₹/quintal)
- `modal_price`: Most common price (₹/quintal)
- `variety`: Variety of the commodity

## Usage in Market Trends UI

The real data can be used to populate:

1. **Crop Demand Signals**
   - Calculate demand trends from price movements
   - Identify commodities with increasing prices
   - Show percentage changes

2. **Price Volatility Indicator**
   - Calculate variance between min and max prices
   - Categorize as high/medium/low risk
   - Show actual commodity names and percentages

3. **AI Forecast Status**
   - Display number of records processed
   - Show last update timestamp
   - Indicate data freshness

## Next Steps

### To Display Real Data:
1. Parse `marketData()` in the template
2. Calculate price volatility from min/max prices
3. Identify trending commodities
4. Update UI cards with actual values
5. Add data refresh functionality

### Example Calculations:
```typescript
// Price Volatility
const volatility = ((max_price - min_price) / modal_price) * 100;

// Risk Level
const risk = volatility > 15 ? 'High' : volatility > 8 ? 'Medium' : 'Low';

// Demand Signal
const priceChange = (current_price - previous_price) / previous_price * 100;
const demand = priceChange > 5 ? 'High' : priceChange > 2 ? 'Moderate' : 'Stable';
```

## API Limits & Considerations

- **Rate Limiting**: Data.gov.in may have rate limits
- **Data Freshness**: AGMARKNET data updated daily
- **Record Limit**: Currently fetching 100 records per request
- **Caching**: Consider caching data to reduce API calls

## Testing

### Test Backend Endpoint:
```bash
curl http://localhost:5000/api/market-data
```

### Expected Response:
- Status: 200 OK
- Content-Type: application/json
- Body: Market data with commodities array

## Error Handling

### Backend Errors:
- API key validation
- Network errors
- Invalid response format
- Rate limit exceeded

### Frontend Errors:
- Display error message in UI
- Provide retry functionality
- Log errors to console
- Fallback to static data if needed

## Security

- API key stored in `.env.local` (not committed to git)
- Backend proxies requests (API key not exposed to frontend)
- CORS enabled for local development
- Environment-specific configuration

## Documentation References

- **Data.gov.in**: https://data.gov.in
- **AGMARKNET**: https://agmarknet.gov.in
- **API Documentation**: Available on Data.gov.in portal
