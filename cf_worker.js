export default {
  async fetch(request) {
    const url = new URL(request.url);
    const path = url.pathname;

    const notAsset = (path) => !path.startsWith('/css/') && !path.startsWith('/images') && !path.startsWith('/fonts')

    if (['/', '/index'].includes(path)) {
      return fetch(new Request('https://static-site.t3.storage.dev/index.html', request));
    }

    if (path.endsWith('/') && notAsset(path)) {
      return fetch(new Request(`https://static-site.t3.storage.dev${path}index.html`, request))
    }
    
    if (!path.includes('.') && notAsset(path)) {
      return fetch(new Request(`https://static-site.t3.storage.dev${path}/index.html`, request))
    }

    return fetch(new Request(`https://static-site.t3.storage.dev${path}`, request));
  }
};