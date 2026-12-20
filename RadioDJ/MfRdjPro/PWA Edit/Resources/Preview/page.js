(() => {
  'use strict';
  const root = document.documentElement.dataset.fxPreviewRoot || './';
  const station = document.documentElement.dataset.fxPreviewStation || 'Radio station';
  const embedded = new URLSearchParams(location.search).get('embed') === '1';
  if (embedded) document.body.classList.add('embed');
  const byId = id => document.getElementById(id);
  const setText = (id, value) => { const el = byId(id); if (el) el.textContent = value; };
  const clean = (value, fallback) => typeof value === 'string' ? value.slice(0, 160) : fallback;
  const state = {show: 'Evening Session', dj: 'DJ Preview', artist: 'Sample Artist',
    track: 'Your next favourite track', listeners: 42, mode: 'onair', playing: true, muted: true};
  const videos = [...document.querySelectorAll('video')];
  const audios = [...document.querySelectorAll('audio')];
  const canvases = [];
  const streams = [];
  const urls = [];
  const indicators = [];

  function sendChild() {
    const child = byId('rdjStreamFrame');
    if (child && child.contentWindow)
      child.contentWindow.postMessage({type: 'FACTORYX_PREVIEW_STATE', state}, '*');
  }

  function render() {
    setText('year', String(new Date().getFullYear()));
    setText('stationName', station);
    setText('playerDjName', state.dj);
    setText('djName', state.dj);
    setText('playerShowName', state.show);
    setText('showTitle', state.show);
    setText('showName', state.show);
    setText('trackArtist', state.artist);
    setText('trackTitle', state.track);
    setText('listeners', Math.max(0, state.listeners).toLocaleString());
    const status = state.mode === 'offline' ? 'Offline - preview' :
      state.mode === 'connecting' ? 'Connecting - preview' :
      state.playing ? 'Playing demo - silent preview' : 'Paused - preview';
    for (const id of ['streamStatusText', 'videoStatusText', 'statusText', 'playerStatus']) setText(id, status);
    setText('enableVideoAudioButton', state.muted ? 'Enable Audio' : 'Disable Audio');
    const start = byId('btnStart');
    if (start) { start.textContent = state.playing ? 'Pause' : 'Play'; start.setAttribute('aria-label', start.textContent + ' demo'); }
    for (const media of [...videos, ...audios]) {
      media.muted = state.muted;
      if (state.playing && state.mode === 'onair') media.play().catch(() => {});
      else media.pause();
    }
    for (const indicator of indicators) {
      indicator.hidden = state.mode === 'onair';
      indicator.textContent = state.mode === 'offline' ? 'Offline - preview' : 'Connecting - preview';
    }
    sendChild();
  }

  function apply(incoming) {
    for (const key of ['show', 'dj', 'artist', 'track']) state[key] = clean(incoming[key], state[key]);
    const count = Number(incoming.listeners);
    if (Number.isFinite(count)) state.listeners = Math.max(0, Math.min(9999999, Math.floor(count)));
    if (['onair', 'connecting', 'offline'].includes(incoming.mode)) state.mode = incoming.mode;
    if (typeof incoming.playing === 'boolean') state.playing = incoming.playing;
    if (typeof incoming.muted === 'boolean') state.muted = incoming.muted;
    render();
  }

  // Create local demonstration media. No broadcast URLs or network requests run.
  function silentAudio() {
    const rate = 8000, samples = rate * 30;
    const buffer = new ArrayBuffer(44 + samples * 2), view = new DataView(buffer);
    const word = (offset, text) => [...text].forEach((ch, index) => view.setUint8(offset + index, ch.charCodeAt(0)));
    word(0, 'RIFF'); view.setUint32(4, buffer.byteLength - 8, true); word(8, 'WAVE');
    word(12, 'fmt '); view.setUint32(16, 16, true); view.setUint16(20, 1, true);
    view.setUint16(22, 1, true); view.setUint32(24, rate, true); view.setUint32(28, rate * 2, true);
    view.setUint16(32, 2, true); view.setUint16(34, 16, true); word(36, 'data');
    view.setUint32(40, samples * 2, true);
    const url = URL.createObjectURL(new Blob([buffer], {type: 'audio/wav'}));
    urls.push(url);
    return url;
  }
  for (const audio of audios) {
    audio.src = silentAudio(); audio.controls = true; audio.loop = true; audio.preload = 'metadata';
  }

  function draw(canvas, time) {
    const ctx = canvas.getContext('2d');
    const style = getComputedStyle(document.documentElement);
    const colour = name => style.getPropertyValue(name).trim();
    const background = colour('--bg') || '#06101c';
    const accent = colour('--cyan') || '#4bdcf5';
    ctx.fillStyle = background; ctx.fillRect(0, 0, canvas.width, canvas.height);
    const glow = ctx.createRadialGradient(640, 290, 10, 640, 290, 650);
    glow.addColorStop(0, accent + '55'); glow.addColorStop(1, background);
    ctx.fillStyle = glow; ctx.fillRect(0, 0, canvas.width, canvas.height);
    ctx.fillStyle = accent; ctx.font = 'bold 22px Segoe UI';
    ctx.fillText('PWA GUI PREVIEW', 64, 86);
    ctx.fillStyle = colour('--text') || '#f4fbff'; ctx.font = 'bold 50px Segoe UI';
    ctx.fillText(state.show || station, 64, 210, 1150);
    ctx.font = '30px Segoe UI'; ctx.fillText(state.dj, 64, 266, 1150);
    ctx.font = '26px Segoe UI'; ctx.fillText(state.artist + ' - ' + state.track, 64, 328, 1150);
    ctx.fillStyle = accent;
    for (let i = 0; i < 64; i++) {
      const active = state.playing && state.mode === 'onair';
      const height = active ? 25 + Math.abs(Math.sin(time / 650 + i * 0.41)) * 140 : 8;
      ctx.fillRect(64 + i * 18, 580 - height, 10, height);
    }
    ctx.fillStyle = colour('--muted') || '#b0c7d6'; ctx.font = '22px Segoe UI';
    const label = state.mode === 'offline' ? 'OFFLINE - sample state' :
      state.mode === 'connecting' ? 'CONNECTING - sample state' :
      state.playing ? 'Local demonstration - no broadcast audio' : 'Paused - local demonstration';
    ctx.fillText(label, 64, 650, 1150);
  }
  for (const video of videos) {
    video.controls = true; video.muted = true; video.playsInline = true;
    const canvas = document.createElement('canvas'); canvas.width = 1280; canvas.height = 720;
    draw(canvas, 0); canvases.push(canvas);
    if (canvas.captureStream) {
      const stream = canvas.captureStream(12); streams.push(stream); video.srcObject = stream;
    } else video.poster = canvas.toDataURL('image/png');
    const indicator = document.createElement('div');
    indicator.style.cssText = 'position:absolute;top:16px;right:16px;padding:8px 14px;border-radius:8px;background:#102235;color:#fff;font:16px Segoe UI;pointer-events:none';
    video.parentElement.append(indicator); indicators.push(indicator);
  }
  let lastDraw = 0;
  function animate(time) {
    if (time - lastDraw > 80) { for (const canvas of canvases) draw(canvas, time); lastDraw = time; }
    requestAnimationFrame(animate);
  }
  if (canvases.length) requestAnimationFrame(animate);

  const listen = (id, handler) => { const el = byId(id); if (el) el.addEventListener('click', handler); };
  listen('btnStart', () => { state.playing = !state.playing; state.mode = 'onair'; render(); });
  listen('btnStop', () => { state.playing = false; render(); });
  listen('playButton', () => { state.playing = !state.playing; render(); });
  listen('enableVideoAudioButton', () => { state.muted = !state.muted; render(); });
  listen('btnClear', () => setText('log', 'Preview log cleared. No live server is connected.'));
  setText('log', 'Full GUI preview: local demo media and sample metadata. No stream connection.');
  const child = byId('rdjStreamFrame');
  if (child) child.addEventListener('load', sendChild);
  window.addEventListener('message', event => {
    if (event.source === parent && event.data?.type === 'FACTORYX_PREVIEW_STATE') apply(event.data.state || {});
    if (child && event.source === child.contentWindow && event.data?.type === 'FACTORYX_PREVIEW_READY') sendChild();
  });
  document.addEventListener('click', event => {
    const link = event.target.closest('a');
    if (link && !link.getAttribute('href')?.startsWith('#')) event.preventDefault();
  });
  window.addEventListener('pagehide', () => {
    for (const stream of streams) stream.getTracks().forEach(track => track.stop());
    for (const url of urls) URL.revokeObjectURL(url);
  });
  function reportSize() {
    if (embedded || parent === window) return;
    const content = document.querySelector('.page') || document.body;
    parent.postMessage({type:'FACTORYX_PREVIEW_SIZE', height:Math.ceil(content.getBoundingClientRect().height) + 4}, '*');
  }
  if (!embedded) {
    new ResizeObserver(reportSize).observe(document.querySelector('.page') || document.body);
    window.addEventListener('load', reportSize);
    window.addEventListener('resize', reportSize);
  }
  render();
  try {
    const sample = new URLSearchParams(location.search).get('sample');
    if (sample) apply(JSON.parse(sample));
  } catch (_) {}
  parent.postMessage({type: 'FACTORYX_PREVIEW_READY'}, '*');
  if (parent === window && location.hostname === '127.0.0.1' && new URLSearchParams(location.search).get('live') === '1') {
    const revision = Number(location.pathname.match(/\/r\/(\d+)\//)?.[1] || 0);
    const refresh = async () => {
      try {
        const response = await fetch('/state', {cache:'no-store', signal:AbortSignal.timeout(4000)});
        const next = await response.json();
        if (next.revision > revision && /^r\/[1-9][0-9]*\/index\.html$/.test(next.page)) {
          location.replace('/' + next.page + '?live=1&sample=' + encodeURIComponent(JSON.stringify(state)));
          return;
        }
      } catch (_) {}
      setTimeout(refresh, 700);
    };
    refresh();
  }
})();
