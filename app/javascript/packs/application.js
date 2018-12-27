import "bootstrap";
import * as ActiveStorage from "activestorage";
import "../utils/direct_uploads.js";

ActiveStorage.start();

import { dragCard } from '../components/drag_card';
dragCard();

// import { defaultOpen, openTab } from '../components/switch_tabs';
// defaultOpen();
// openTab(evt, tabName);

