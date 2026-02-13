# AgroVision - Weather Integration Setup

## Architecture Overview

The application now uses a **backend API** to fetch weather data from OpenWeatherMap, which the frontend consumes.

### Backend (Node.js + Express)
- **Location**: `backend/server.js`
- **Port**: `5000`
- **Endpoint**: `GET /api/weather?lat={latitude}&lon={longitude}`
- **Features**:
  - Loads API key from `.env.local`
  - Proxies requests to OpenWeatherMap API
  - Returns weather data in metric units (°C)

### Frontend (Angular)
- **Service**: `src/app/services/weather.service.ts`
- **Component**: `src/app.component.ts`
- **UI**: ClimateIQ card in dashboard (`src/app.component.html`)

### Environment Configuration
- **File**: `.env.local` (root directory)
- **Variables**:
  ```
  OPENWEATHER_API_KEY=2586fb243cf214245056c4edc494ee84
  ```

## Running the Application

### 1. Start Backend Server
```bash
node backend/server.js
```
Server runs on: `http://localhost:5000`

### 2. Start Frontend
```bash
npm run dev
```
Frontend runs on: `http://localhost:3001` (or the port shown in terminal)

## ClimateIQ Dashboard Features

The ClimateIQ card displays **live weather data**:
- **Temperature** (°C) - Large gauge display
- **Humidity** (%)
- **Wind Speed** (m/s)
- **Atmospheric Pressure** (hPa)
- **Sunrise Time**
- **Wind Direction** (degrees)
- **Weather Condition** (e.g., "clear sky", "light rain")

### Default Location
Currently set to **San Francisco** (Lat: 37.7749, Lon: -122.4194)

### Customizing Location
To change the location, update the coordinates in `src/app.component.ts`:
```typescript
fetchWeather() {
    this.weatherService.getWeather(YOUR_LAT, YOUR_LON).subscribe({
        // ...
    });
}
```

## API Response Structure
```json
{
  "main": {
    "temp": 15.5,
    "humidity": 65,
    "pressure": 1013
  },
  "wind": {
    "speed": 3.5,
    "deg": 180
  },
  "weather": [
    {
      "description": "clear sky"
    }
  ],
  "sys": {
    "sunrise": 1675342800
  }
}
```

## Dependencies Added
- `express` - Web framework
- `cors` - Enable CORS
- `dotenv` - Environment variables
- `axios` - HTTP client
- `@angular/common/http` - Angular HTTP client

## Notes
- The backend handles the API key securely (not exposed to frontend)
- Weather data refreshes on component initialization
- Loading state shown while fetching data
- Error handling implemented for failed requests
