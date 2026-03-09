const LISTENED_STORAGE_KEY = "sips-listened-letters";

const CARD_THEMES = [
  { accent: "#ff7b54", strong: "#c24f2e", soft: "#ffe2d4" },
  { accent: "#5c9dff", strong: "#2b62b8", soft: "#dcedff" },
  { accent: "#ffb703", strong: "#c98700", soft: "#fff0c0" },
  { accent: "#67c266", strong: "#34803d", soft: "#daf5d6" },
  { accent: "#9c7bff", strong: "#624ab5", soft: "#eadfff" },
  { accent: "#ff77aa", strong: "#c34c79", soft: "#ffe0ed" }
];

const state = {
  letters: [],
  cards: new Map(),
  listened: new Set(),
  activeLetter: null,
  currentUtterance: null,
  cancelReason: null,
  pendingStart: null,
  pendingTimer: null,
  lastPlayedLetter: null,
  voices: [],
  selectedVoice: null,
  speechReady: false
};

const dom = {};

document.addEventListener("DOMContentLoaded", init);

async function init() {
  cacheDom();
  attachGlobalEvents();
  state.listened = loadListenedLetters();
  initSpeech();
  await loadLetters();
  renderCards();
  updateProgress();
  syncUi();
}

function cacheDom() {
  dom.grid = document.getElementById("card-grid");
  dom.template = document.getElementById("card-template");
  dom.liveStatus = document.getElementById("live-status");
  dom.speechNote = document.getElementById("speech-note");
  dom.stopAllButton = document.getElementById("stop-all-button");
  dom.surpriseButton = document.getElementById("surprise-button");
  dom.playerDock = document.getElementById("player-dock");
  dom.playerTitle = document.getElementById("player-title");
  dom.replayButton = document.getElementById("replay-button");
  dom.dockStopButton = document.getElementById("dock-stop-button");
  dom.listenedCount = document.getElementById("listened-count");
  dom.heroMessage = document.getElementById("hero-message");
}

function attachGlobalEvents() {
  dom.surpriseButton.addEventListener("click", handleSurprise);
  dom.stopAllButton.addEventListener("click", () => stopSpeech("manual"));
  dom.dockStopButton.addEventListener("click", () => stopSpeech("manual"));
  dom.replayButton.addEventListener("click", replayLastStory);

  window.addEventListener("beforeunload", () => stopSpeech("manual"));
  window.addEventListener("pagehide", () => stopSpeech("manual"));
}

function initSpeech() {
  if (!supportsSpeech()) {
    dom.speechNote.textContent =
      "This browser cannot play stories out loud. Try a recent version of Chrome, Edge, or Safari.";
    dom.speechNote.classList.add("is-warning");
    state.speechReady = false;
    return;
  }

  state.speechReady = true;
  window.speechSynthesis.cancel();
  refreshVoices();

  if ("onvoiceschanged" in window.speechSynthesis) {
    window.speechSynthesis.onvoiceschanged = refreshVoices;
  }
}

async function loadLetters() {
  try {
    const response = await fetch("data/letters.json");
    if (!response.ok) {
      throw new Error(`Request failed with status ${response.status}`);
    }

    const payload = await response.json();
    state.letters = payload
      .slice()
      .sort((left, right) => left.letter.localeCompare(right.letter));
  } catch (error) {
    dom.grid.innerHTML = `
      <div class="intro-strip">
        <p class="intro-title">We could not load the alphabet cards.</p>
        <p class="intro-text">Refresh the page and try again.</p>
      </div>
    `;
    console.error(error);
  }
}

function renderCards() {
  if (!state.letters.length) {
    return;
  }

  const fragment = document.createDocumentFragment();
  state.cards.clear();

  state.letters.forEach((item, index) => {
    const theme = CARD_THEMES[index % CARD_THEMES.length];
    const node = dom.template.content.firstElementChild.cloneNode(true);
    const visual = node.querySelector(".card-visual");
    const image = node.querySelector(".card-image");
    const letterPill = node.querySelector(".letter-pill");
    const statusPill = node.querySelector(".status-pill");
    const word = node.querySelector(".card-word");
    const caption = node.querySelector(".card-caption");
    const playButton = node.querySelector(".card-button--play");
    const stopButton = node.querySelector(".card-button--stop");
    const sparkleLayer = node.querySelector(".sparkle-layer");

    node.dataset.letter = item.letter;
    node.style.setProperty("--theme-accent", theme.accent);
    node.style.setProperty("--theme-accent-strong", theme.strong);
    node.style.setProperty("--theme-soft", theme.soft);
    node.style.animationDelay = `${index * 35}ms`;

    letterPill.textContent = item.letter;
    word.textContent = item.word;
    caption.textContent = `Tap to hear ${item.word} tell a cheerful story.`;

    image.src = item.image;
    image.alt = item.alt;

    visual.setAttribute("aria-label", `Play ${item.word} story`);
    playButton.setAttribute("aria-label", `Play ${item.word} story`);
    stopButton.setAttribute("aria-label", `Stop ${item.word} story`);

    const startStory = () => playStory(item);
    visual.addEventListener("click", startStory);
    playButton.addEventListener("click", startStory);
    stopButton.addEventListener("click", () => {
      if (state.activeLetter === item.letter) {
        stopSpeech("manual");
      }
    });

    state.cards.set(item.letter, {
      item,
      node,
      visual,
      statusPill,
      playButton,
      stopButton,
      sparkleLayer
    });

    fragment.appendChild(node);
  });

  dom.grid.innerHTML = "";
  dom.grid.appendChild(fragment);
}

function playStory(item) {
  if (!state.speechReady) {
    announce(`${item.word} cannot speak in this browser.`);
    return;
  }

  state.lastPlayedLetter = item.letter;
  state.pendingStart = item;

  if (state.pendingTimer) {
    window.clearTimeout(state.pendingTimer);
  }

  const shouldWait =
    Boolean(state.currentUtterance) ||
    window.speechSynthesis.speaking ||
    window.speechSynthesis.pending;

  if (shouldWait) {
    stopSpeech("switch");
    state.pendingTimer = window.setTimeout(() => {
      state.pendingTimer = null;
      if (state.pendingStart?.letter === item.letter) {
        startSpeech(item);
      }
    }, 120);
    return;
  }

  startSpeech(item);
}

function startSpeech(item) {
  if (!supportsSpeech()) {
    return;
  }

  state.pendingStart = null;

  const utterance = new SpeechSynthesisUtterance(item.story);
  utterance.rate = 0.84;
  utterance.pitch = 1.06;
  utterance.volume = 1;
  utterance.lang = state.selectedVoice?.lang || "en-US";

  if (state.selectedVoice) {
    utterance.voice = state.selectedVoice;
  }

  utterance.onstart = () => {
    state.activeLetter = item.letter;
    state.cancelReason = null;
    setHeroMessage(`${item.word} is sharing a story.`);
    announce(`${item.word} story started.`);
    syncUi();
  };

  utterance.onend = () => {
    finishSpeech(item, utterance, false);
  };

  utterance.onerror = (event) => {
    if (event.error === "interrupted" || event.error === "canceled") {
      finishSpeech(item, utterance, false);
      return;
    }

    finishSpeech(item, utterance, true);
  };

  state.currentUtterance = utterance;
  window.speechSynthesis.speak(utterance);
}

function finishSpeech(item, utterance, hadError) {
  if (state.currentUtterance !== utterance) {
    return;
  }

  const reason = state.cancelReason;
  state.currentUtterance = null;
  state.activeLetter = null;
  state.cancelReason = null;

  if (!reason && !hadError) {
    state.lastPlayedLetter = item.letter;
    markListened(item.letter);
    celebrateCard(item.letter);
    setHeroMessage(`${item.word} finished. Pick another story or replay it.`);
    announce(`${item.word} story finished.`);
  } else if (reason === "manual") {
    setHeroMessage(`${item.word} stopped. Tap any card to start again.`);
    announce(`${item.word} story stopped.`);
  } else if (hadError) {
    setHeroMessage(`Speech had a hiccup. Try ${item.word} again.`);
    announce(`${item.word} story could not play.`);
  }

  syncUi();
}

function stopSpeech(reason = "manual") {
  if (!supportsSpeech()) {
    return;
  }

  if (reason === "manual") {
    state.pendingStart = null;
    if (state.pendingTimer) {
      window.clearTimeout(state.pendingTimer);
    }
  }

  if (
    state.currentUtterance ||
    window.speechSynthesis.speaking ||
    window.speechSynthesis.pending
  ) {
    state.cancelReason = reason;
    window.speechSynthesis.cancel();
    return;
  }

  state.activeLetter = null;
  state.currentUtterance = null;
  state.cancelReason = null;
  syncUi();
}

function replayLastStory() {
  const letterToReplay = state.activeLetter || state.lastPlayedLetter;
  const item = state.letters.find((entry) => entry.letter === letterToReplay);

  if (!item) {
    announce("Choose a card to hear a story.");
    return;
  }

  scrollCardIntoView(item.letter);
  playStory(item);
}

function handleSurprise() {
  if (!state.letters.length) {
    return;
  }

  const choices =
    state.letters.length > 1
      ? state.letters.filter((item) => item.letter !== state.activeLetter)
      : state.letters;

  const randomIndex = Math.floor(Math.random() * choices.length);
  const selection = choices[randomIndex];

  setHeroMessage(`Surprise! ${selection.word} is up next.`);
  scrollCardIntoView(selection.letter);
  playStory(selection);
}

function scrollCardIntoView(letter) {
  const card = state.cards.get(letter)?.node;
  if (!card) {
    return;
  }

  card.scrollIntoView({ behavior: "smooth", block: "center" });
}

function syncUi() {
  const activeCard = state.cards.get(state.activeLetter);
  const playerCard = state.cards.get(state.activeLetter || state.lastPlayedLetter);

  document.body.classList.toggle(
    "has-player",
    Boolean(state.activeLetter || state.lastPlayedLetter)
  );

  dom.playerDock.classList.toggle(
    "is-visible",
    Boolean(state.activeLetter || state.lastPlayedLetter)
  );

  if (state.activeLetter) {
    dom.playerTitle.textContent = `${activeCard.item.word} is speaking now`;
  } else if (playerCard) {
    dom.playerTitle.textContent = `Replay ${playerCard.item.word} whenever you want`;
  } else {
    dom.playerTitle.textContent = "No story playing yet";
  }

  dom.stopAllButton.disabled = !state.activeLetter;
  dom.dockStopButton.disabled = !state.activeLetter;
  dom.replayButton.disabled = !state.lastPlayedLetter && !state.activeLetter;

  state.cards.forEach(({ item, node, visual, statusPill, playButton, stopButton }) => {
    const isActive = item.letter === state.activeLetter;
    const isListened = state.listened.has(item.letter);

    node.classList.toggle("is-active", isActive);
    node.classList.toggle("is-listened", isListened);

    statusPill.textContent = isActive ? "Talking" : isListened ? "Heard it!" : "Ready";
    playButton.textContent = isActive || isListened ? "Replay Story" : "Play Story";
    playButton.disabled = !state.speechReady;
    visual.disabled = !state.speechReady;
    stopButton.disabled = !isActive;
  });

  updateProgress();
}

function celebrateCard(letter) {
  const card = state.cards.get(letter);
  if (!card) {
    return;
  }

  card.node.classList.add("is-celebrating");
  card.sparkleLayer.innerHTML = "";

  const offsets = [
    { x: "-34px", y: "-26px", left: "18%", top: "24%" },
    { x: "34px", y: "-32px", left: "72%", top: "22%" },
    { x: "-48px", y: "20px", left: "25%", top: "54%" },
    { x: "46px", y: "26px", left: "70%", top: "52%" },
    { x: "-12px", y: "-50px", left: "46%", top: "18%" },
    { x: "8px", y: "44px", left: "50%", top: "62%" }
  ];

  offsets.forEach((offset, index) => {
    const sparkle = document.createElement("span");
    sparkle.className = "sparkle";
    sparkle.style.left = offset.left;
    sparkle.style.top = offset.top;
    sparkle.style.setProperty("--sparkle-x", offset.x);
    sparkle.style.setProperty("--sparkle-y", offset.y);
    sparkle.style.animationDelay = `${index * 55}ms`;
    sparkle.innerHTML = `
      <svg viewBox="0 0 24 24" focusable="false" aria-hidden="true">
        <path d="M12 2.6l2.7 5.5 6.1.9-4.4 4.3 1 6.1-5.4-2.9-5.4 2.9 1-6.1L3.2 9l6.1-.9L12 2.6z" fill="currentColor"></path>
      </svg>
    `;
    card.sparkleLayer.appendChild(sparkle);
  });

  window.setTimeout(() => {
    card.node.classList.remove("is-celebrating");
    card.sparkleLayer.innerHTML = "";
  }, 900);
}

function markListened(letter) {
  if (state.listened.has(letter)) {
    return;
  }

  state.listened.add(letter);
  saveListenedLetters();
  updateProgress();
}

function updateProgress() {
  dom.listenedCount.textContent = String(state.listened.size);
}

function setHeroMessage(message) {
  dom.heroMessage.textContent = message;
}

function announce(message) {
  dom.liveStatus.textContent = message;
}

function loadListenedLetters() {
  try {
    const raw = window.localStorage.getItem(LISTENED_STORAGE_KEY);
    if (!raw) {
      return new Set();
    }

    const parsed = JSON.parse(raw);
    return new Set(Array.isArray(parsed) ? parsed : []);
  } catch {
    return new Set();
  }
}

function saveListenedLetters() {
  try {
    window.localStorage.setItem(
      LISTENED_STORAGE_KEY,
      JSON.stringify(Array.from(state.listened))
    );
  } catch {
    // Ignore storage failures and keep the experience moving.
  }
}

function refreshVoices() {
  if (!supportsSpeech()) {
    return;
  }

  state.voices = window.speechSynthesis.getVoices();
  state.selectedVoice = pickVoice(state.voices);

  if (state.selectedVoice) {
    dom.speechNote.textContent = `Ready to tell stories with ${state.selectedVoice.name}.`;
    dom.speechNote.classList.add("is-ready");
    dom.speechNote.classList.remove("is-warning");
    return;
  }

  dom.speechNote.textContent =
    "Speech is ready. Your browser will choose the best available voice.";
  dom.speechNote.classList.add("is-ready");
  dom.speechNote.classList.remove("is-warning");
}

function pickVoice(voices) {
  const englishVoices = voices.filter((voice) =>
    voice.lang.toLowerCase().startsWith("en")
  );

  if (!englishVoices.length) {
    return null;
  }

  const preferredNames = [
    /aria/i,
    /jenny/i,
    /samantha/i,
    /zira/i,
    /serena/i,
    /google us english/i,
    /daniel/i
  ];

  const scoredVoices = englishVoices
    .map((voice) => {
      let score = 0;

      preferredNames.forEach((pattern, index) => {
        if (pattern.test(voice.name)) {
          score += 18 - index;
        }
      });

      if (voice.localService) {
        score += 6;
      }

      if (voice.lang.toLowerCase() === "en-us") {
        score += 5;
      }

      return { voice, score };
    })
    .sort((left, right) => right.score - left.score);

  return scoredVoices[0]?.voice || englishVoices[0];
}

function supportsSpeech() {
  return "speechSynthesis" in window && "SpeechSynthesisUtterance" in window;
}
