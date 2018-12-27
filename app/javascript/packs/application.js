import "bootstrap";
import * as ActiveStorage from "activestorage";
import "../utils/direct_uploads.js";

ActiveStorage.start();

import { dragCard } from '../components/drag_card';
dragCard();

import { defaultOpen, openTab } from '../components/switch_tabs';

const tabFavorites = document.getElementById("tabFavorites");
tabFavorites.addEventListener("click", (event) => {
  const clickEvent = event
  const tabName = tabFavorites.name;
  openTab(clickEvent, tabName);
});

const tabBookings = document.getElementById("tabBookings");
tabBookings.addEventListener("click", (event) => {
  const clickEvent = event
  const tabName= tabBookings.name;
  openTab(clickEvent, tabName);
});
defaultOpen();
