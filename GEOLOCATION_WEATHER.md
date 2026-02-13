# Geolocation-Based Weather Integration

## Overview
The ClimateIQ dashboard now requests the user's location permission and displays weather data for their actual location in real-time.

## How It Works

### 1. Location Permission Request
When the app loads, it automatically requests the user's location using the browser's Geolocation API:
- **Permission Dialog**: Browser shows a native permission prompt
- **User Action Required**: User must click "Allow" to share location
- **Fallback**: If denied, shows error message with retry button

### 2. Weather Data Flow
```
User Opens App
    ↓
Request Location Permission
    ↓
[User Allows] → Get Coordinates (lat, lon)
    ↓
Send to Backend API (localhost:5000)
    ↓
Backend Fetches from OpenWeatherMap
    ↓
Display in ClimateIQ Dashboard
```

### 3. Error Handling
The app handles various error scenarios:
- **Permission Denied**: Shows message asking user to enable location
- **Position Unavailable**: Location service not available
- **Timeout**: Request took too long
- **API Errors**: Weather data fetch failed

## UI States

### Loading State
- Spinning refresh icon
- Message: "Requesting location access..."

### Error State
- Red location_off icon
- Error message explaining the issue
- **Retry Button**: Allows user to try again

### Success State
Shows live weather data:
- **Temperature** (°C) - Large gauge display
- **Humidity** (%)
- **Wind Speed** (m/s)
- **Atmospheric Pressure** (hPa)
- **Sunrise Time** (local time)
- **Wind Direction** (degrees)
- **Weather Condition** (description)

## Implementation Details

### Frontend (app.component.ts)
```typescript
fetchWeather() {
  navigator.geolocation.getCurrentPosition(
    (position) => {
      const lat = position.coords.latitude;
      const lon = position.coords.longitude;
      this.weatherService.getWeather(lat, lon).subscribe(...)
    },
    (error) => {
      // Handle permission denied, timeout, etc.
    },
    {
      enableHighAccuracy: true,
      timeout: 10000,
      maximumAge: 0
    }
  );
}
```

### Backend (backend/server.js)
```javascript
app.get('/api/weather', async (req, res) => {
  const { lat, lon } = req.query;
  const url = `https://api.openweathermap.org/data/2.5/weather?lat=${lat}&lon=${lon}&appid=${API_KEY}&units=metric`;
  const response = await axios.get(url);
  res.json(response.data);
});
```

## Time Display
- **Sunrise/Sunset**: Automatically converted to user's local timezone
- **Format**: Uses Angular's `date` pipe with 'shortTime' format
- **Example**: "8:40 PM"

## Geolocation Options

### enableHighAccuracy: true
- Uses GPS if available for more precise location
- May take longer and use more battery

### timeout: 10000
- Maximum wait time: 10 seconds
- Prevents indefinite waiting

### maximumAge: 0
- Always gets fresh location
- No cached data used

## Browser Compatibility
Works in all modern browsers that support:
- Geolocation API (navigator.geolocation)
- HTTPS (required for geolocation in production)

## Testing Locally
1. **Allow Location**: Click "Allow" when browser asks
2. **Deny Location**: Click "Block" to test error state
3. **Retry**: Click retry button to request permission again

## Privacy & Security
- Location is only used to fetch weather data
- Not stored or sent to any third-party services
- User must explicitly grant permission each session
- HTTPS required in production for geolocation to work

## Future Enhancements
- Add location name display (city, country)
- Cache last known location
- Manual location input option
- Multiple location support
- Weather forecast (hourly/daily)
