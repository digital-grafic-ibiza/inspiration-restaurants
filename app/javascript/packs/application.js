import "bootstrap";
import * as ActiveStorage from "activestorage";
import "../utils/direct_uploads.js";

ActiveStorage.start();

import { dragCard } from '../components/drag_card';
dragCard();

import { initMapbox } from './init_mapbox'
initMapbox();

import 'select2/dist/css/select2.css';

import { initSelect2 } from '../components/init_select2';

initSelect2();
