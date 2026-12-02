import {createHash} from "node:crypto";

// Explicit product scope; unselected APIs remain in the full inventory.
const narrow={
  Window:"window self document name location history navigator origin localStorage sessionStorage customElements innerWidth innerHeight devicePixelRatio scrollX scrollY pageXOffset pageYOffset screen getComputedStyle matchMedia requestAnimationFrame cancelAnimationFrame setTimeout clearTimeout setInterval clearInterval queueMicrotask atob btoa fetch structuredClone postMessage scroll scrollTo scrollBy performance crypto isSecureContext",
  Document:"URL documentURI baseURI compatMode characterSet charset contentType doctype documentElement body head title readyState visibilityState hidden defaultView activeElement currentScript cookie referrer domain location implementation createElement createElementNS createTextNode createComment createDocumentFragment createEvent createRange createTreeWalker createNodeIterator importNode adoptNode getElementById getElementsByTagName getElementsByTagNameNS getElementsByClassName getElementsByName querySelector querySelectorAll children firstElementChild lastElementChild childElementCount append prepend replaceChildren forms images links scripts styleSheets adoptedStyleSheets scrollingElement elementFromPoint elementsFromPoint hasFocus getSelection",
  Element:"namespaceURI prefix localName tagName id className classList slot attributes hasAttributes getAttributeNames getAttribute getAttributeNS setAttribute setAttributeNS removeAttribute removeAttributeNS toggleAttribute hasAttribute hasAttributeNS getAttributeNode setAttributeNode removeAttributeNode matches closest getElementsByTagName getElementsByTagNameNS getElementsByClassName querySelector querySelectorAll children firstElementChild lastElementChild childElementCount previousElementSibling nextElementSibling before after replaceWith remove append prepend replaceChildren insertAdjacentElement insertAdjacentText insertAdjacentHTML innerHTML outerHTML attachShadow shadowRoot assignedSlot getBoundingClientRect getClientRects scrollIntoView scroll scrollTo scrollBy scrollTop scrollLeft scrollHeight scrollWidth clientTop clientLeft clientWidth clientHeight",
  HTMLElement:"title lang translate dir hidden inert accessKey draggable spellcheck contentEditable isContentEditable dataset style innerText outerText tabIndex click focus blur offsetParent offsetTop offsetLeft offsetWidth offsetHeight",
  Navigator:"userAgent platform language languages onLine hardwareConcurrency maxTouchPoints cookieEnabled vendor product appName appVersion appCodeName webdriver userAgentData",
  Performance:"now timeOrigin mark measure getEntries getEntriesByName getEntriesByType clearMarks clearMeasures",
  Crypto:"getRandomValues randomUUID subtle",
  ShadowRoot:"mode host innerHTML activeElement delegatesFocus slotAssignment adoptedStyleSheets styleSheets getElementById onslotchange",
  CharacterData:"data length substringData appendData insertData deleteData replaceData before after replaceWith remove previousElementSibling nextElementSibling",
  Text:"constructor splitText wholeText assignedSlot",
  EventTarget:"constructor addEventListener removeEventListener dispatchEvent",
  Request:"constructor method url headers destination referrer referrerPolicy mode credentials cache redirect integrity keepalive signal body bodyUsed clone arrayBuffer blob formData json text bytes",
  CustomElementRegistry:"define get whenDefined upgrade",
  IntersectionObserver:"constructor root rootMargin thresholds observe unobserve disconnect takeRecords"
};
const core="Node EventTarget Event CustomEvent MutationObserver MutationRecord CharacterData Text Comment DocumentFragment DocumentType DOMImplementation NodeList HTMLCollection DOMTokenList NamedNodeMap Attr DOMStringMap ShadowRoot CustomElementRegistry HTMLSlotElement Range Selection TreeWalker NodeIterator HTMLInputElement HTMLTextAreaElement HTMLSelectElement HTMLOptionElement HTMLFormElement HTMLButtonElement HTMLAnchorElement HTMLImageElement HTMLScriptElement HTMLLinkElement HTMLIFrameElement CSSStyleDeclaration CSSStyleSheet StyleSheet StyleSheetList MediaQueryList DOMRect DOMRectReadOnly URL URLSearchParams Headers Request Response FormData Blob File AbortController AbortSignal TextEncoder TextDecoder ReadableStream ReadableStreamDefaultReader WritableStream WritableStreamDefaultWriter TransformStream History Location Storage SubtleCrypto DOMException IntersectionObserver IntersectionObserverEntry ResizeObserver ResizeObserverEntry MessageChannel MessagePort MessageEvent MouseEvent KeyboardEvent FocusEvent InputEvent UIEvent".split(" ");
const extended="Worker SharedWorker BroadcastChannel ServiceWorker ServiceWorkerContainer ServiceWorkerRegistration IDBFactory IDBDatabase IDBTransaction IDBObjectStore IDBIndex IDBRequest IDBOpenDBRequest IDBCursor IDBKeyRange Cache CacheStorage FileReader TextEncoderStream TextDecoderStream CompressionStream DecompressionStream HTMLCanvasElement CanvasRenderingContext2D ImageData Path2D DOMMatrix DOMPoint PerformanceObserver PerformanceEntry PerformanceResourceTiming PerformanceNavigationTiming XMLHttpRequest XMLHttpRequestUpload WebSocket EventSource PointerEvent TouchEvent DragEvent DataTransfer ClipboardEvent Screen VisualViewport".split(" ");
const legacyFiles=new Set(["DOM-Style.idl"]);
export function selectProfile(inventory,name="full") {
  if(name==="full") return inventory;
  if(!["spa-core","spa-extended"].includes(name)) throw new Error("Unknown compatibility profile: "+name);
  const policy=new Set([...core,...Object.keys(narrow),...(name==="spa-extended"?extended:[])]);
  const definitions=inventory.definitions.filter(d=>["interface","namespace"].includes(d.kind)&&policy.has(d.name)&&d.applicable!==false&&!legacyFiles.has(d.source?.file));
  const ids=new Set(definitions.map(d=>d.id));
  const members=inventory.members.filter(m=>ids.has(m.interfaceId)&&m.applicable!==false&&!legacyFiles.has(m.source?.file)&&(!Object.hasOwn(narrow,m.interface)||narrow[m.interface].split(" ").includes(m.name)));
  const groups=new Map();
  for(const m of members){const list=groups.get(m.interfaceId)??[];list.push(m);groups.set(m.interfaceId,list);}
  const profileHash="sha256:"+createHash("sha256").update(JSON.stringify({version:2,name,policy:[...policy].sort(),narrow,legacyFiles:[...legacyFiles]})).digest("hex");
  return {...inventory,profile:name,profileHash,definitions:definitions.map(d=>({...d,members:groups.get(d.id)??[]})),members,
    profileScope:{fullDefinitions:inventory.definitions.length,fullMembers:inventory.members.length,selectedDefinitions:definitions.length,selectedMembers:members.length,notSelectedMeaning:"outside current product scope; not a support verdict"}};
}
