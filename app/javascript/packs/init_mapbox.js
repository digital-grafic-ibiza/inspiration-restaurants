import 'mapbox-gl/dist/mapbox-gl.css'
import mapboxgl from 'mapbox-gl/dist/mapbox-gl.js';


const initMapbox = () => {
  const mapElement = document.getElementById('map');

  if (mapElement) { // only build a map if there's a div#map to inject into
    mapboxgl.accessToken = mapElement.dataset.mapboxApiKey;

    const map = new mapboxgl.Map({
      container: 'map',
      style: 'mapbox://styles/mapbox/streets-v10'
    });

    const markers = JSON.parse(mapElement.dataset.markers);
    // Here we store map markers in an array
    const mapMarkers = []

    markers.forEach((marker) => {
      const popup = new mapboxgl.Popup().setHTML(marker.infoWindow.content);

      const newMarker = new mapboxgl.Marker()
        .setLngLat([marker.lng, marker.lat])
        .setPopup(popup)
        .addTo(map);
      mapMarkers.push(newMarker)
      // We use the "getElement" funtion provided by mapbox-gl to access to the marker's HTML an set an id
      newMarker.getElement().dataset.markerId = marker.id;
      // Put a microphone on the new marker listening for a mouseenter event
      newMarker.getElement().addEventListener('mouseenter', (e) => toggleCardHighlighting(e) );
      // We put a microphone on listening for a mouseleave event
      newMarker.getElement().addEventListener('mouseleave', (e) => toggleCardHighlighting(e) );
    });

    fitMapToMarkers(map, markers);
    // We give the array of marker to a new function called "openInfoWindow"
    openInfoWindow(mapMarkers);
  }
};

  const fitMapToMarkers = (map, markers) => {
    const bounds = new mapboxgl.LngLatBounds();
    markers.forEach(marker => bounds.extend([ marker.lng, marker.lat ]));
    map.fitBounds(bounds, { padding: 70, maxZoom: 15, speed: 2.5 });
  };

  const openInfoWindow = (markers) => {
    const cards = document.querySelectorAll('.listing');
    cards.forEach((card, index) => {
      card.addEventListener('mouseenter', () => {
        markers[index].togglePopup();
      });
      card.addEventListener('mouseleave', () => {
        markers[index].togglePopup();
      });
    });
  }

  const toggleCardHighlighting = (event) => {
    // We select the card corresponding to the marker's id
    const card = document.querySelector(`[data-restaurant-id="${event.currentTarget.dataset.markerId}"]`);
    // Then we toggle the class "highlight" to the card
    card.classList.toggle('highlight');
  }

const addressInput = document.getElementById('restaurant_address');

if (addressInput) {
  const places = require('places.js');
  const placesAutocomplete = places({
    container: addressInput
  });
}

const fullAddressInput = document.getElementById('restaurant_full_address');

if (fullAddressInput) {
  const places = require('places.js');
  const placesAutocomplete = places({
    container: fullAddressInput
  });
}

export { initMapbox };
