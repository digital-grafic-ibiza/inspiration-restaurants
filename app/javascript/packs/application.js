import "bootstrap";
import * as ActiveStorage from "activestorage";
import "../utils/direct_uploads.js";

ActiveStorage.start();

import { initMapbox } from './init_mapbox'
initMapbox();

import 'select2/dist/css/select2.css';

import { initSelect2 } from '../components/init_select2';
import { sticky } from '../components/sticky';

initSelect2();
sticky();
