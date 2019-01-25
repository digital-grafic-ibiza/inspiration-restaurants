import "bootstrap";
import * as ActiveStorage from "activestorage";
import "../utils/direct_uploads.js";
import 'components/flatpickr'
import { initMapbox } from './init_mapbox';
import 'select2/dist/css/select2.css';
import { initSelect2 } from '../components/init_select2';

ActiveStorage.start();
initMapbox();
initSelect2();

