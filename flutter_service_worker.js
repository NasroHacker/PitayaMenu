'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {".git/COMMIT_EDITMSG": "cf91ffd98e706583e03273df7865fa8c",
".git/config": "273209b3048b6a54e7c0512ef5f9e112",
".git/description": "a0a7c3fff21f2aea3cfa1d0316dd816c",
".git/HEAD": "5ab7a4355e4c959b0c5c008f202f51ec",
".git/hooks/applypatch-msg.sample": "ce562e08d8098926a3862fc6e7905199",
".git/hooks/commit-msg.sample": "579a3c1e12a1e74a98169175fb913012",
".git/hooks/fsmonitor-watchman.sample": "a0b2633a2c8e97501610bd3f73da66fc",
".git/hooks/post-update.sample": "2b7ea5cee3c49ff53d41e00785eb974c",
".git/hooks/pre-applypatch.sample": "054f9ffb8bfe04a599751cc757226dda",
".git/hooks/pre-commit.sample": "5029bfab85b1c39281aa9697379ea444",
".git/hooks/pre-merge-commit.sample": "39cb268e2a85d436b9eb6f47614c3cbc",
".git/hooks/pre-push.sample": "2c642152299a94e05ea26eae11993b13",
".git/hooks/pre-rebase.sample": "56e45f2bcbc8226d2b4200f7c46371bf",
".git/hooks/pre-receive.sample": "2ad18ec82c20af7b5926ed9cea6aeedd",
".git/hooks/prepare-commit-msg.sample": "2b5c047bdb474555e1787db32b2d2fc5",
".git/hooks/push-to-checkout.sample": "c7ab00c7784efeadad3ae9b228d4b4db",
".git/hooks/sendemail-validate.sample": "4d67df3a8d5c98cb8565c07e42be0b04",
".git/hooks/update.sample": "647ae13c682f7827c22f5fc08a03674e",
".git/index": "6df4df45cd448cc543c493420e0f0e95",
".git/info/exclude": "036208b4a1ab4a235d75c181e685e5a3",
".git/logs/HEAD": "b9400ce9e5578be3663011a8759a0a7d",
".git/logs/refs/heads/gh-pages": "b9400ce9e5578be3663011a8759a0a7d",
".git/logs/refs/remotes/origin/gh-pages": "f5c61464bac062f7931a2db06186a32f",
".git/objects/06/e1ae8187fe3e94d26ad6c74744fbb366df569e": "fb4d9486ad368cb179c4845864c29c6f",
".git/objects/08/27c17254fd3959af211aaf91a82d3b9a804c2f": "360dc8df65dabbf4e7f858711c46cc09",
".git/objects/09/4211230b61899da5aa45b1aa85e2a996d862bf": "2a7e803d59d3ecb23f9d2a979b13207f",
".git/objects/1f/ac9fd2ce7e46bfc4399c57494d875a5d04ac6c": "84eae704dc5b5cbc22ee6836ed2e5e57",
".git/objects/20/52ab6d04d85450e7c3520a501054a7bd5ff69c": "25445fd112cf3109557d5bb10e35c73b",
".git/objects/20/d5914cb00b252445b6f2777356abd573bcc6fd": "9a295d6248cf212185fb28e2fb1d2ef3",
".git/objects/2a/d5e61c2379e646ea9006fbe75e4fc9fa990cbb": "07b6b6091858364f16ec00b7df211844",
".git/objects/2d/13eadf6279a0fb5fdf83546cf63bb9d0cb551a": "ed0e350718743101ab27189998cff1ee",
".git/objects/3a/8cda5335b4b2a108123194b84df133bac91b23": "1636ee51263ed072c69e4e3b8d14f339",
".git/objects/42/70363d23e215313d8f7d5c984a412fc0a5ba43": "36694e832e0f5fbdd63cf6a0bdb8957c",
".git/objects/45/38e7f6078a5b32bd9166ecc3bb064d539c5cbc": "8640a769221c66cb57e1683a990f0a35",
".git/objects/46/4ab5882a2234c39b1a4dbad5feba0954478155": "2e52a767dc04391de7b4d0beb32e7fc4",
".git/objects/49/e0f13dcb2e40270666350eea790f60ff980fdc": "875e509ad552affb6dad9bdbc3eb1f22",
".git/objects/4b/825dc642cb6eb9a060e54bf8d69288fbee4904": "75589287973d2772c2fc69d664e10822",
".git/objects/51/03e757c71f2abfd2269054a790f775ec61ffa4": "d437b77e41df8fcc0c0e99f143adc093",
".git/objects/68/43fddc6aef172d5576ecce56160b1c73bc0f85": "2a91c358adf65703ab820ee54e7aff37",
".git/objects/6b/9862a1351012dc0f337c9ee5067ed3dbfbb439": "85896cd5fba127825eb58df13dfac82b",
".git/objects/6f/7661bc79baa113f478e9a717e0c4959a3f3d27": "985be3a6935e9d31febd5205a9e04c4e",
".git/objects/71/842013f54ae73ce8b667ee415da0f44938cf7e": "3c11fbb00a0f5bf98b4be654aaada896",
".git/objects/78/529ee9990d8d194eb4224b772f11dcaac75027": "ea4a442670092478df3ce398fd5a0929",
".git/objects/7c/3463b788d022128d17b29072564326f1fd8819": "37fee507a59e935fc85169a822943ba2",
".git/objects/7d/855e22dc3b8e8fb890820034672b146d7cf983": "3a7daaf439901a198c5443a7134387d9",
".git/objects/83/ea662c421bbebc74378fa65d120a928ff5b9c8": "4b18702bb74283642881e47bbfab5531",
".git/objects/85/63aed2175379d2e75ec05ec0373a302730b6ad": "997f96db42b2dde7c208b10d023a5a8e",
".git/objects/88/cfd48dff1169879ba46840804b412fe02fefd6": "e42aaae6a4cbfbc9f6326f1fa9e3380c",
".git/objects/8a/aa46ac1ae21512746f852a42ba87e4165dfdd1": "1d8820d345e38b30de033aa4b5a23e7b",
".git/objects/8e/21753cdb204192a414b235db41da6a8446c8b4": "1e467e19cabb5d3d38b8fe200c37479e",
".git/objects/93/b363f37b4951e6c5b9e1932ed169c9928b1e90": "c8d74fb3083c0dc39be8cff78a1d4dd5",
".git/objects/96/a7e587216b34522a6cda64aa2dce177a155dbe": "1ebef100280689fbfccc36fc472196ae",
".git/objects/96/b261107f4d38a854f720c56ce05b2213ee1161": "d6c3a24909dc8ca553c6639a6eaecfca",
".git/objects/a7/3f4b23dde68ce5a05ce4c658ccd690c7f707ec": "ee275830276a88bac752feff80ed6470",
".git/objects/ad/ced61befd6b9d30829511317b07b72e66918a1": "37e7fcca73f0b6930673b256fac467ae",
".git/objects/ae/1a63b1a3ad280bd334e3b66550ce1f8ebb071d": "a775b82df03d58727ce6495aa77a3357",
".git/objects/b6/429611287f7d308ac04d6756ef5123ece3eb70": "3570d71b83031b02b829fcdd6437f12a",
".git/objects/b7/49bfef07473333cf1dd31e9eed89862a5d52aa": "36b4020dca303986cad10924774fb5dc",
".git/objects/b9/2a0d854da9a8f73216c4a0ef07a0f0a44e4373": "f62d1eb7f51165e2a6d2ef1921f976f3",
".git/objects/b9/3e39bd49dfaf9e225bb598cd9644f833badd9a": "666b0d595ebbcc37f0c7b61220c18864",
".git/objects/bb/da908e64a2462d92d9eb8f05913690c3baab70": "370ea3c6e21cb3f07cd15518a0072564",
".git/objects/be/a657cb239cb3d5bf5e1950d2edd8663530cebc": "c8d302d2a5b69d758cef44de62c18395",
".git/objects/be/df13772f29e199d4f72214a6c899f116ee2a65": "ba0a3a8597e0365283888e02df841285",
".git/objects/c8/3af99da428c63c1f82efdcd11c8d5297bddb04": "144ef6d9a8ff9a753d6e3b9573d5242f",
".git/objects/ca/98624bc566d1521b20ec1e85192ff5e205134b": "7318c6fca29031ae89e90b1c53aa97de",
".git/objects/cb/2fd06abf7d2a858b79a140000f30a012a93663": "b7766341c6dca2ca0300db832b1449e0",
".git/objects/cb/f22d87d8bc1063bb74deebe2685460bd44a69d": "77e3b4ebb2ecd8b50b3ce5ea767dc4d0",
".git/objects/cc/d6edd40a36caf45520d93a4f995bb6c420388b": "43d3dfd91fae71dbc6ad0a213a42d34c",
".git/objects/d1/2044e23899c86a81193d49f1ab0c00a0e2d769": "0c4f9f49866c354521285c9b371aabde",
".git/objects/d3/3cedb199af5aac9881d91a1a0afd41ea5149ef": "7e5cab83a7db760da3365880dec4e680",
".git/objects/d3/85db3baaa731f04ab542ca614338b348ad8fd0": "1bac74a24aef235d07176381439029f8",
".git/objects/d4/3532a2348cc9c26053ddb5802f0e5d4b8abc05": "3dad9b209346b1723bb2cc68e7e42a44",
".git/objects/d6/9c56691fbdb0b7efa65097c7cc1edac12a6d3e": "868ce37a3a78b0606713733248a2f579",
".git/objects/d7/7cfefdbe249b8bf90ce8244ed8fc1732fe8f73": "9c0876641083076714600718b0dab097",
".git/objects/d9/5b1d3499b3b3d3989fa2a461151ba2abd92a07": "a072a09ac2efe43c8d49b7356317e52e",
".git/objects/e4/b647507a8ffdf3e951b16580d4fbe03bb4455d": "d0a4ba29fe7749b3af41866515ed614b",
".git/objects/e9/94225c71c957162e2dcc06abe8295e482f93a2": "2eed33506ed70a5848a0b06f5b754f2c",
".git/objects/ea/f9b9caa0624e94b9321e63d56d81e263724763": "7a944c2299a04c8ccd591ca2c48b993e",
".git/objects/eb/9b4d76e525556d5d89141648c724331630325d": "37c0954235cbe27c4d93e74fe9a578ef",
".git/objects/f3/3e0726c3581f96c51f862cf61120af36599a32": "afcaefd94c5f13d3da610e0defa27e50",
".git/objects/f5/72b90ef57ee79b82dd846c6871359a7cb10404": "e68f5265f0bb82d792ff536dcb99d803",
".git/objects/f6/e6c75d6f1151eeb165a90f04b4d99effa41e83": "95ea83d65d44e4c524c6d51286406ac8",
".git/objects/fd/05cfbc927a4fedcbe4d6d4b62e2c1ed8918f26": "5675c69555d005a1a244cc8ba90a402c",
".git/refs/heads/gh-pages": "8c9e485059f52d3e1237e22a95ed7307",
".git/refs/remotes/origin/gh-pages": "8c9e485059f52d3e1237e22a95ed7307",
"assets/AssetManifest.bin": "fdca07373fb9ba47a1146c78356de88c",
"assets/AssetManifest.bin.json": "c3cdc3e8e518835ea9debf4a4bc12a43",
"assets/assets/images/Crousty_chicken.png": "820ff0599df1897e6760413665437182",
"assets/assets/images/logo.jpg": "24eda115b5f2b84145204c499378194d",
"assets/assets/images/nemmes.jpg": "062aa0e7255fd1baf55aa7b4fda09c4e",
"assets/assets/images/Nouilles_boeuf.png": "3cea7b432bf4ee40af0bec1b588e32db",
"assets/assets/images/Nouilles_crevettes.png": "20f438b0eeca4cd8513340180521acf4",
"assets/assets/images/Nouilles_poulet.png": "830bb47ef5ab57b3495dfb134d418439",
"assets/assets/images/pitaya_logo.jpg": "b10f9e188eea1162e9ca971fec4e92a4",
"assets/assets/images/pitaya_logo.png": "9ebce4321dd28f3dbe54c86f01910f10",
"assets/assets/images/pitaya_logo_clean.png": "e989524ef26a968653deff5ea03b7a67",
"assets/assets/images/Riz_boeuf.png": "be5477fbc54b7b3d5891b5775bcfa565",
"assets/assets/images/Riz_crevettes.png": "3af64cba39a18d32c92a6dda91333687",
"assets/assets/images/Riz_poulet.png": "7090512f4f87917ea49b1385542f4bb0",
"assets/assets/images/wokpourenfant.jpg": "6a0d1e6ffa40bb990f0333bd27fce37b",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/fonts/MaterialIcons-Regular.otf": "d8a33b16dd6e73985679222f8bb6375d",
"assets/NOTICES": "32a12292acbdaf4ed426aea28c8cb8ba",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/shaders/stretch_effect.frag": "40d68efbbf360632f614c731219e95f0",
"canvaskit/canvaskit.js": "8331fe38e66b3a898c4f37648aaf7ee2",
"canvaskit/canvaskit.js.symbols": "a3c9f77715b642d0437d9c275caba91e",
"canvaskit/canvaskit.wasm": "9b6a7830bf26959b200594729d73538e",
"canvaskit/chromium/canvaskit.js": "a80c765aaa8af8645c9fb1aae53f9abf",
"canvaskit/chromium/canvaskit.js.symbols": "e2d09f0e434bc118bf67dae526737d07",
"canvaskit/chromium/canvaskit.wasm": "a726e3f75a84fcdf495a15817c63a35d",
"canvaskit/skwasm.js": "8060d46e9a4901ca9991edd3a26be4f0",
"canvaskit/skwasm.js.symbols": "3a4aadf4e8141f284bd524976b1d6bdc",
"canvaskit/skwasm.wasm": "7e5f3afdd3b0747a1fd4517cea239898",
"canvaskit/skwasm_heavy.js": "740d43a6b8240ef9e23eed8c48840da4",
"canvaskit/skwasm_heavy.js.symbols": "0755b4fb399918388d71b59ad390b055",
"canvaskit/skwasm_heavy.wasm": "b0be7910760d205ea4e011458df6ee01",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "24bc71911b75b5f8135c949e27a2984e",
"flutter_bootstrap.js": "09eca97f4138e742ffa52f4baf55398c",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "5e8e8856dbda3a057899234d69ce8aa8",
"/": "5e8e8856dbda3a057899234d69ce8aa8",
"main.dart.js": "6f8be62ec0b26b83ec79096af7c50e9a",
"manifest.json": "962b2b5df9d867d50ffabe60f911a8fe",
"version.json": "ecc2a81986c4655be71fc81f1c2a7f08"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
