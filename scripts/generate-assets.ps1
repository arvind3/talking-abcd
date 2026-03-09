$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function Write-Utf8NoBom {
  param(
    [Parameter(Mandatory = $true)][string]$Path,
    [Parameter(Mandatory = $true)][string]$Content
  )

  $fullPath = Join-Path $root $Path
  $directory = Split-Path -Parent $fullPath
  if (-not (Test-Path $directory)) {
    New-Item -ItemType Directory -Force -Path $directory | Out-Null
  }

  [System.IO.File]::WriteAllText($fullPath, $Content, $utf8NoBom)
}

$letters = @()

$letters += @(
  [ordered]@{
    letter = 'A'
    word = 'Apple'
    slug = 'a-apple'
    alt = 'Smiling red apple character with a leaf'
    bg = '#FFF6DB'
    soft = '#FFE5B4'
    glow = '#FFD166'
    accent = '#FF6B5E'
    trim = '#FFB703'
    art = @'
<g transform="translate(0 8)">
  <path d="M0 -72C-10 -88 -2 -102 12 -106C24 -108 34 -100 36 -90C20 -88 8 -82 0 -72Z" fill="#49B96E" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <path d="M4 -74C2 -90 8 -104 18 -112" fill="none" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <circle cx="-18" cy="-2" r="50" fill="#FF6B5E" stroke="#24415D" stroke-width="6"/>
  <circle cx="24" cy="-2" r="46" fill="#FF7A6C" stroke="#24415D" stroke-width="6"/>
  <ellipse cx="3" cy="10" rx="52" ry="56" fill="#FF6B5E"/>
  <ellipse cx="-16" cy="-10" rx="12" ry="18" fill="#FFFFFF" opacity="0.22"/>
  <circle cx="-14" cy="10" r="4.5" fill="#24415D"/>
  <circle cx="18" cy="10" r="4.5" fill="#24415D"/>
  <path d="M-2 26C8 35 18 35 28 26" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <circle cx="-30" cy="26" r="6" fill="#FFB0A7"/>
  <circle cx="34" cy="26" r="6" fill="#FFB0A7"/>
</g>
'@
    story = @'
Hi! I'm Apple! A is for Apple! I grow on a tree in warm sunshine. First I bloom like a little flower, and then I turn round and shiny. My skin can be red, green, or golden, and I smell fresh and sweet. When someone takes a bite, I go crunch, crunch, crunch! I love lunch boxes, picnic blankets, and cozy kitchen tables. Sometimes I become slices. Sometimes I swirl into applesauce or hide in a pie. Leaves dance near me when the wind says hello. Can you pat your tummy and say Apple? Apple, Apple, Apple! I am juicy, cheerful, and happy to meet you today.
'@.Trim()
  }
  [ordered]@{
    letter = 'B'
    word = 'Ball'
    slug = 'b-ball'
    alt = 'Colorful striped ball with a smiling face'
    bg = '#E6F6FF'
    soft = '#CBEAFF'
    glow = '#91D5FF'
    accent = '#2C9EFF'
    trim = '#FFD166'
    art = @'
<g>
  <circle cx="0" cy="0" r="62" fill="#69C6FF" stroke="#24415D" stroke-width="6"/>
  <path d="M-52 -22C-18 -50 18 -50 52 -22" fill="none" stroke="#FFD166" stroke-width="16" stroke-linecap="round"/>
  <path d="M-56 18C-16 -8 16 -8 56 18" fill="none" stroke="#FF7B54" stroke-width="16" stroke-linecap="round"/>
  <path d="M-12 -60C-2 -24 -2 24 -12 60" fill="none" stroke="#FFFFFF" stroke-width="10" opacity="0.45" stroke-linecap="round"/>
  <circle cx="-18" cy="8" r="4.5" fill="#24415D"/>
  <circle cx="16" cy="8" r="4.5" fill="#24415D"/>
  <path d="M-4 24C6 34 18 34 28 24" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <circle cx="-28" cy="26" r="6" fill="#FFC1A1"/>
  <circle cx="34" cy="26" r="6" fill="#FFC1A1"/>
</g>
'@
    story = @'
Hi! I'm Ball! B is for Ball! I am round, bouncy, and ready to roll. I zip across the floor and boing back up again. Sometimes I am bright blue. Sometimes I am red, yellow, or rainbow striped. I love playground games, backyard tosses, and happy clapping hands. When little feet kick me, I zoom with a soft thump. When little hands catch me, I cuddle right in. Bounce, bounce, bounce! Roll, roll, roll! I like being shared with friends because playtime feels better together. Can you tap your knees and say Ball? I am a playful pal, and I am cheering for your next big bounce.
'@.Trim()
  }
  [ordered]@{
    letter = 'C'
    word = 'Cat'
    slug = 'c-cat'
    alt = 'Friendly orange cat face with whiskers'
    bg = '#FFF1E1'
    soft = '#FFD8B0'
    glow = '#FFCC80'
    accent = '#FF9F43'
    trim = '#FFE27A'
    art = @'
<g transform="translate(0 6)">
  <path d="M-48 -20L-30 -72L-2 -38" fill="#FFB866" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <path d="M48 -20L30 -72L2 -38" fill="#FFB866" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <circle cx="0" cy="0" r="58" fill="#FFC874" stroke="#24415D" stroke-width="6"/>
  <path d="M-18 -6L-6 6L-30 6Z" fill="#F6A2A2"/>
  <path d="M18 -6L30 6L6 6Z" fill="#F6A2A2"/>
  <circle cx="-18" cy="6" r="4.5" fill="#24415D"/>
  <circle cx="18" cy="6" r="4.5" fill="#24415D"/>
  <path d="M-4 14L4 14L0 20Z" fill="#F78C8C"/>
  <path d="M0 20C6 30 18 30 24 22" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M0 20C-6 30 -18 30 -24 22" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M-12 22H-44" stroke="#24415D" stroke-width="4" stroke-linecap="round"/>
  <path d="M-12 28H-42" stroke="#24415D" stroke-width="4" stroke-linecap="round"/>
  <path d="M12 22H44" stroke="#24415D" stroke-width="4" stroke-linecap="round"/>
  <path d="M12 28H42" stroke="#24415D" stroke-width="4" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Cat! C is for Cat! I have soft fur, tiny paws, and bright whiskers that wiggle. I tiptoe very quietly, and then I curl into a cozy ball. My ears listen for little sounds, like a toy bell or a bird outside the window. When I feel happy, I purr, purr, purr like a warm humming song. I like sunbeams on the rug and gentle pats on my back. Sometimes I stretch long and slow. Sometimes I chase a string and pounce with a silly wiggle. Meow, meow! Can you rub your cheeks and say Cat? I am cuddly, curious, and full of friendly little surprises.
'@.Trim()
  }
  [ordered]@{
    letter = 'D'
    word = 'Dog'
    slug = 'd-dog'
    alt = 'Happy brown dog face with floppy ears'
    bg = '#FFF1EA'
    soft = '#FFD5C7'
    glow = '#FFC09F'
    accent = '#FF8A65'
    trim = '#FFE082'
    art = @'
<g transform="translate(0 6)">
  <ellipse cx="-42" cy="-8" rx="20" ry="34" fill="#9E6A43" stroke="#24415D" stroke-width="6" transform="rotate(-18 -42 -8)"/>
  <ellipse cx="42" cy="-8" rx="20" ry="34" fill="#9E6A43" stroke="#24415D" stroke-width="6" transform="rotate(18 42 -8)"/>
  <circle cx="0" cy="0" r="56" fill="#C78A56" stroke="#24415D" stroke-width="6"/>
  <ellipse cx="0" cy="18" rx="28" ry="22" fill="#F8E5CF" stroke="#24415D" stroke-width="6"/>
  <circle cx="-16" cy="0" r="4.5" fill="#24415D"/>
  <circle cx="16" cy="0" r="4.5" fill="#24415D"/>
  <ellipse cx="0" cy="12" rx="8" ry="6" fill="#24415D"/>
  <path d="M0 18C6 28 18 28 24 20" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M0 18C-6 28 -18 28 -24 20" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <circle cx="-28" cy="22" r="6" fill="#F4BCAB"/>
  <circle cx="28" cy="22" r="6" fill="#F4BCAB"/>
</g>
'@
    story = @'
Hi! I'm Dog! D is for Dog! I have waggy tail swishes and happy floppy ears. I love to sniff the grass, run beside my family, and wait at the door with bright eyes. My paws go pat, pat, pat on the floor. My nose is cool, and my tongue can be very silly. When I feel excited, I bark, woof, woof, and wiggle all over. I like balls, belly rubs, and long walks in the sunshine. Sometimes I nap in a warm corner and dream puppy dreams. Can you wave your hand like a tail and say Dog? I am loyal, playful, and so glad you came to visit me.
'@.Trim()
  }
  [ordered]@{
    letter = 'E'
    word = 'Elephant'
    slug = 'e-elephant'
    alt = 'Gentle elephant face with a curled trunk'
    bg = '#EEF4FF'
    soft = '#D8E5FF'
    glow = '#B8C8FF'
    accent = '#7D8CFF'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 4)">
  <ellipse cx="-42" cy="-2" rx="28" ry="36" fill="#B7C2D9" stroke="#24415D" stroke-width="6"/>
  <ellipse cx="42" cy="-2" rx="28" ry="36" fill="#B7C2D9" stroke="#24415D" stroke-width="6"/>
  <circle cx="0" cy="0" r="56" fill="#CAD3E8" stroke="#24415D" stroke-width="6"/>
  <circle cx="-18" cy="-6" r="4.5" fill="#24415D"/>
  <circle cx="18" cy="-6" r="4.5" fill="#24415D"/>
  <path d="M-12 14C-8 42 12 44 8 16" fill="#B7C2D9" stroke="#24415D" stroke-width="6" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M8 16C14 30 26 32 34 24" fill="none" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M-4 20C2 28 16 28 22 20" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <circle cx="-28" cy="18" r="6" fill="#E8B2B2"/>
  <circle cx="28" cy="18" r="6" fill="#E8B2B2"/>
</g>
'@
    story = @'
Hi! I'm Elephant! E is for Elephant! I am big, gentle, and full of wonder. My ears are wide like fans, and my trunk is long and clever. I can lift leaves, splash water, and trumpet hello with a joyful sound. My feet go stomp, stomp, stomp, but I can still walk softly with my family. I like muddy puddles, tall grass, and cool shady trees. Sometimes I spray water over my back on a hot day. Sometimes I swish my tail and listen to birds nearby. Can you stretch out an arm like a trunk and say Elephant? I am strong, calm, and happy to share a giant hello with you.
'@.Trim()
  }
  [ordered]@{
    letter = 'F'
    word = 'Fish'
    slug = 'f-fish'
    alt = 'Smiling orange fish swimming with bubbles'
    bg = '#E3FAFF'
    soft = '#BFEFFF'
    glow = '#8ADBF7'
    accent = '#23B5D3'
    trim = '#FFE082'
    art = @'
<g transform="translate(0 4)">
  <ellipse cx="-8" cy="0" rx="58" ry="36" fill="#FF9B54" stroke="#24415D" stroke-width="6"/>
  <path d="M42 0L82 -28L82 28Z" fill="#FFB26B" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <path d="M-12 0C8 -18 26 -18 44 0C26 18 8 18 -12 0Z" fill="#FFC971" opacity="0.85"/>
  <circle cx="-28" cy="-6" r="4.5" fill="#24415D"/>
  <path d="M-18 14C-8 24 8 24 18 14" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M6 -32L18 -52L28 -28" fill="#FFD166" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <circle cx="78" cy="-46" r="8" fill="#8ADBF7" opacity="0.9"/>
  <circle cx="96" cy="-28" r="6" fill="#8ADBF7" opacity="0.8"/>
  <circle cx="110" cy="-12" r="4" fill="#8ADBF7" opacity="0.7"/>
</g>
'@
    story = @'
Hi! I'm Fish! F is for Fish! I swish through cool water with my shiny tail. My fins flutter left and right, and bubbles pop all around me. Sometimes I sparkle silver. Sometimes I shimmer orange, blue, or gold. I like waving sea plants, smooth pebbles, and watery sunbeams dancing above my head. When I turn quickly, I flash like a little ribbon. Swim, swish, glide! I do not wear shoes, because the water is my cozy home. Tiny bubbles tickle my nose, and gentle waves rock me side to side. Can you move your hands like fins and say Fish? I am slippery, twirly, and glad you splashed by.
'@.Trim()
  }
  [ordered]@{
    letter = 'G'
    word = 'Grapes'
    slug = 'g-grapes'
    alt = 'Bunch of purple grapes with a smiling face'
    bg = '#F4ECFF'
    soft = '#E0D1FF'
    glow = '#C8A2FF'
    accent = '#9B6BFF'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 6)">
  <path d="M10 -78C8 -92 16 -104 28 -112" fill="none" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M8 -72C26 -92 46 -90 58 -70C38 -70 22 -64 8 -72Z" fill="#5EC46B" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <circle cx="-18" cy="-18" r="24" fill="#8B5CF6" stroke="#24415D" stroke-width="6"/>
  <circle cx="18" cy="-18" r="24" fill="#8B5CF6" stroke="#24415D" stroke-width="6"/>
  <circle cx="-36" cy="18" r="24" fill="#A855F7" stroke="#24415D" stroke-width="6"/>
  <circle cx="0" cy="18" r="24" fill="#A855F7" stroke="#24415D" stroke-width="6"/>
  <circle cx="36" cy="18" r="24" fill="#A855F7" stroke="#24415D" stroke-width="6"/>
  <circle cx="-18" cy="54" r="24" fill="#7C3AED" stroke="#24415D" stroke-width="6"/>
  <circle cx="18" cy="54" r="24" fill="#7C3AED" stroke="#24415D" stroke-width="6"/>
  <circle cx="-12" cy="16" r="4.5" fill="#24415D"/>
  <circle cx="16" cy="16" r="4.5" fill="#24415D"/>
  <path d="M-4 32C4 40 16 40 24 32" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! We're Grapes! G is for Grapes! We grow together in a bunch, all snuggled close on a curly green vine. Some of us are purple. Some of us are green. We feel smooth and round, and we pop with juicy sweetness. Warm sunshine helps us grow bigger and brighter. Breezes rustle the leaves above us while birds sing nearby. Sometimes we ride home in a grocery bag. Sometimes we chill in the refrigerator and feel extra cool. Pop, pop, munch, munch! Can you open your hands wide and say Grapes? We are tiny, tasty, and always happier when we stick together.
'@.Trim()
  }
)

$letters += @(
  [ordered]@{
    letter = 'V'
    word = 'Van'
    slug = 'v-van'
    alt = 'Blue van with smiling headlights'
    bg = '#EDF5FF'
    soft = '#D8E9FF'
    glow = '#B9D2FF'
    accent = '#6B92FF'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 14)">
  <path d="M-82 18V-12C-82 -30 -68 -44 -50 -44H18C42 -44 56 -32 66 -12L82 8V18Z" fill="#6EA8FF" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <rect x="-46" y="-32" width="34" height="24" rx="8" fill="#DDF1FF" stroke="#24415D" stroke-width="5"/>
  <rect x="-4" y="-32" width="34" height="24" rx="8" fill="#DDF1FF" stroke="#24415D" stroke-width="5"/>
  <circle cx="-44" cy="22" r="18" fill="#FFFFFF" stroke="#24415D" stroke-width="6"/>
  <circle cx="38" cy="22" r="18" fill="#FFFFFF" stroke="#24415D" stroke-width="6"/>
  <circle cx="-44" cy="22" r="7" fill="#24415D"/>
  <circle cx="38" cy="22" r="7" fill="#24415D"/>
  <circle cx="-12" cy="-2" r="4.5" fill="#24415D"/>
  <circle cx="18" cy="-2" r="4.5" fill="#24415D"/>
  <path d="M2 14C12 22 24 22 34 14" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Van! V is for Van! I have four round wheels and plenty of room for happy rides. I can carry families, toys, snacks, and all the things needed for a fun day out. My doors slide open, and everyone climbs in with excited feet. Beep beep! My engine hums while I roll down roads, around corners, and toward new places. Sometimes I visit the park. Sometimes I head to school or the beach. I like seat belts clicked snug and songs playing softly inside. Can you pretend to steer and say Van? I am roomy, helpful, and ready to roll along with you.
'@.Trim()
  }
  [ordered]@{
    letter = 'W'
    word = 'Whale'
    slug = 'w-whale'
    alt = 'Blue whale spraying water from its blowhole'
    bg = '#E8F7FF'
    soft = '#CAEFFF'
    glow = '#9BDFFF'
    accent = '#39A7E0'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 18)">
  <path d="M-74 14C-74 -22 -44 -48 0 -48C34 -48 60 -28 72 -4C82 -8 96 -18 110 -34C108 4 92 26 70 28C58 44 34 54 0 54C-42 54 -74 34 -74 14Z" fill="#4AA8E8" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <path d="M54 -34C62 -56 74 -68 74 -86C90 -74 90 -54 80 -40" fill="none" stroke="#76D7FF" stroke-width="6" stroke-linecap="round"/>
  <path d="M70 -82C74 -94 82 -104 88 -112" fill="none" stroke="#76D7FF" stroke-width="6" stroke-linecap="round"/>
  <circle cx="-16" cy="-2" r="4.5" fill="#24415D"/>
  <path d="M-4 18C8 28 22 28 34 18" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M-50 30C-30 18 -8 18 14 30" fill="none" stroke="#DDF8FF" stroke-width="8" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Whale! W is for Whale! I am huge, gentle, and strong in the deep blue sea. My body glides through the water with slow, graceful swishes. When I rise to the top, I send a misty spout up high. Whoosh! Splash! I hear ocean sounds all around me, from waves above to tiny creatures below. I like cool water, wide horizons, and swimming beside my family. Sometimes I sing long, low songs that travel far away through the sea. Can you puff out air like a whale spout and say Whale? I am mighty, peaceful, and delighted you came to visit my ocean home.
'@.Trim()
  }
  [ordered]@{
    letter = 'X'
    word = 'Xylophone'
    slug = 'x-xylophone'
    alt = 'Colorful xylophone bars with two mallets'
    bg = '#FFF3E9'
    soft = '#FFE0C8'
    glow = '#FFC896'
    accent = '#FF9F6E'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 18)">
  <rect x="-64" y="-8" width="24" height="58" rx="10" fill="#FF6B6B" stroke="#24415D" stroke-width="5"/>
  <rect x="-32" y="-18" width="24" height="68" rx="10" fill="#FFB703" stroke="#24415D" stroke-width="5"/>
  <rect x="0" y="-28" width="24" height="78" rx="10" fill="#8BCB88" stroke="#24415D" stroke-width="5"/>
  <rect x="32" y="-38" width="24" height="88" rx="10" fill="#5CC8FF" stroke="#24415D" stroke-width="5"/>
  <path d="M-80 -54L-16 -10" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <circle cx="-84" cy="-58" r="10" fill="#FFD166" stroke="#24415D" stroke-width="5"/>
  <path d="M76 -54L18 -14" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <circle cx="80" cy="-58" r="10" fill="#FFD166" stroke="#24415D" stroke-width="5"/>
  <circle cx="-10" cy="-42" r="4.5" fill="#24415D"/>
  <circle cx="18" cy="-42" r="4.5" fill="#24415D"/>
  <path d="M2 -24C12 -16 24 -16 34 -24" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Xylophone! X is for Xylophone! I am a music toy with colorful bars lined up in a cheerful row. When little mallets tap me, I ring out ding, ding, ding in bright happy notes. Each bar has its own sound, so songs can hop up high or tiptoe down low. I like playrooms, music corners, and dancing feet nearby. Red, yellow, blue, green, tap and listen! My sounds can be quick, gentle, silly, or grand. Making music feels like painting with sound. Can you tap the air and say Xylophone? I am colorful, musical, and excited to sing a tune with you.
'@.Trim()
  }
  [ordered]@{
    letter = 'Y'
    word = 'Yo-yo'
    slug = 'y-yo-yo'
    alt = 'Red yo-yo spinning on a string'
    bg = '#FFF0F0'
    soft = '#FFD7D7'
    glow = '#FFB3B3'
    accent = '#FF6B6B'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 0)">
  <path d="M0 -78C0 -42 18 -18 18 12" fill="none" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <circle cx="0" cy="38" r="42" fill="#FF6B6B" stroke="#24415D" stroke-width="6"/>
  <circle cx="0" cy="38" r="18" fill="#FFFFFF" opacity="0.25"/>
  <circle cx="-12" cy="30" r="4.5" fill="#24415D"/>
  <circle cx="12" cy="30" r="4.5" fill="#24415D"/>
  <path d="M-2 48C8 56 18 56 28 48" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M0 -92L12 -110" stroke="#FFD166" stroke-width="6" stroke-linecap="round"/>
  <path d="M0 -92L-12 -110" stroke="#FFD166" stroke-width="6" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Yo-yo! Y is for Yo-yo! I spin on a string and zip up and down like a tiny dancer. One moment I drop. The next moment I bounce right back to your hand. Round and round I whirl with a soft hum. Some yo-yos are shiny red. Some are blue, green, or covered in stars. I like practicing tricks slowly, because smooth hands make a smooth spin. Down, up, down, up! Watching me move can feel like magic. I am small enough for a pocket and fun enough for a smile. Can you move your hand up and down and say Yo-yo? I am twirly, playful, and ready for another spin.
'@.Trim()
  }
  [ordered]@{
    letter = 'Z'
    word = 'Zebra'
    slug = 'z-zebra'
    alt = 'Smiling zebra face with black and white stripes'
    bg = '#F6F7FB'
    soft = '#E8EBF5'
    glow = '#D2D8EA'
    accent = '#8A97B8'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 4)">
  <path d="M-38 -26L-20 -70L6 -34" fill="#FFFFFF" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <path d="M38 -26L20 -70L-6 -34" fill="#FFFFFF" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <circle cx="0" cy="0" r="56" fill="#FFFFFF" stroke="#24415D" stroke-width="6"/>
  <path d="M-34 -18C-18 -12 -8 4 -8 30" fill="none" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M-8 -28C6 -18 14 -4 14 24" fill="none" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M20 -24C32 -14 38 0 38 22" fill="none" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <circle cx="-16" cy="4" r="4.5" fill="#24415D"/>
  <circle cx="16" cy="4" r="4.5" fill="#24415D"/>
  <path d="M0 16L8 24H-8Z" fill="#F4A3B4"/>
  <path d="M0 24C6 32 18 32 24 24" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M0 24C-6 32 -18 32 -24 24" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Zebra! Z is for Zebra! I wear black and white stripes from my nose to my tail. No two stripe patterns are exactly the same, so my coat is special just for me. I like grassy fields, warm sunshine, and running beside my herd. My hooves go clip, clip, clip when I gallop fast. I use my stripes to blend together with friends, like a wavy moving pattern. Swish, trot, zoom! I nibble grass, flick my tail, and lift my ears to listen. Can you trace stripes in the air and say Zebra? I am lively, stripy, and so happy you spotted me today.
'@.Trim()
  }
)

$letters += @(
  [ordered]@{
    letter = 'O'
    word = 'Orange'
    slug = 'o-orange'
    alt = 'Bright orange fruit with a leaf and a smile'
    bg = '#FFF2E0'
    soft = '#FFD7A0'
    glow = '#FFB86B'
    accent = '#FF8F1F'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 6)">
  <path d="M10 -72C10 -88 20 -102 34 -108C42 -110 52 -104 56 -94C36 -90 20 -84 10 -72Z" fill="#58B65A" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <circle cx="0" cy="6" r="58" fill="#FF9A22" stroke="#24415D" stroke-width="6"/>
  <ellipse cx="-18" cy="-8" rx="12" ry="18" fill="#FFFFFF" opacity="0.2"/>
  <circle cx="-16" cy="8" r="4.5" fill="#24415D"/>
  <circle cx="16" cy="8" r="4.5" fill="#24415D"/>
  <path d="M-2 24C8 32 18 32 28 24" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M72 12A36 36 0 1 0 72.1 12Z" fill="#FFD066" stroke="#24415D" stroke-width="6"/>
  <path d="M72 12L94 -14" stroke="#24415D" stroke-width="5"/>
  <path d="M72 12L104 2" stroke="#24415D" stroke-width="5"/>
  <path d="M72 12L102 30" stroke="#24415D" stroke-width="5"/>
</g>
'@
    story = @'
Hi! I'm Orange! O is for Orange! I am round, bright, and filled with juicy sunshine. My peel smells fresh and citrusy when it opens. Inside, I hide sweet little sections that pull apart one by one. Sometimes I roll across the counter. Sometimes I ride in a lunch box beside a sandwich. Squeeze, peel, pop! My color is bold and glowing, just like a happy sunset. I like sunny groves, cool fruit bowls, and breakfast tables with big smiles. Can you make a round shape with your hands and say Orange? I am zesty, tasty, and glad to shine for you today.
'@.Trim()
  }
  [ordered]@{
    letter = 'P'
    word = 'Puppy'
    slug = 'p-puppy'
    alt = 'Small spotted puppy face with floppy ears'
    bg = '#FFF2EB'
    soft = '#FFDACC'
    glow = '#FFBC9E'
    accent = '#FF8B6A'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 6)">
  <ellipse cx="-40" cy="-6" rx="18" ry="30" fill="#B58256" stroke="#24415D" stroke-width="6" transform="rotate(-16 -40 -6)"/>
  <ellipse cx="40" cy="-6" rx="18" ry="30" fill="#B58256" stroke="#24415D" stroke-width="6" transform="rotate(16 40 -6)"/>
  <circle cx="0" cy="0" r="54" fill="#F5D1A7" stroke="#24415D" stroke-width="6"/>
  <ellipse cx="-10" cy="6" rx="14" ry="18" fill="#B58256" opacity="0.9"/>
  <ellipse cx="0" cy="18" rx="26" ry="20" fill="#FFF0DE" stroke="#24415D" stroke-width="6"/>
  <circle cx="-16" cy="0" r="4.5" fill="#24415D"/>
  <circle cx="16" cy="0" r="4.5" fill="#24415D"/>
  <ellipse cx="0" cy="12" rx="8" ry="6" fill="#24415D"/>
  <path d="M0 18C6 28 18 28 24 20" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M0 18C-6 28 -18 28 -24 20" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Puppy! P is for Puppy! I am little, bouncy, and full of wiggles. My ears may flop, my paws may slide, and my tail never wants to stay still. I like sniffing shoes, chasing soft toys, and tumbling into cuddly naps. When I hear friendly voices, I run over with bright eyes and a wiggly body. Sometimes I bark tiny woofs. Sometimes I lick a face and make everyone laugh. Play, cuddle, nap, repeat! Growing up takes a lot of fun and a lot of rest. Can you pat your knees and say Puppy? I am sweet, silly, and ready to be your little friend.
'@.Trim()
  }
  [ordered]@{
    letter = 'Q'
    word = 'Quilt'
    slug = 'q-quilt'
    alt = 'Patchwork quilt square with a smiling face'
    bg = '#F5F0FF'
    soft = '#E6DCFF'
    glow = '#D2BCFF'
    accent = '#9C7BFF'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 8)">
  <rect x="-62" y="-62" width="124" height="124" rx="26" fill="#FFFFFF" stroke="#24415D" stroke-width="6"/>
  <rect x="-56" y="-56" width="52" height="52" rx="14" fill="#FF9EC4"/>
  <rect x="4" y="-56" width="52" height="52" rx="14" fill="#8ADBF7"/>
  <rect x="-56" y="4" width="52" height="52" rx="14" fill="#FFD166"/>
  <rect x="4" y="4" width="52" height="52" rx="14" fill="#8BCB88"/>
  <path d="M0 -56V56" stroke="#24415D" stroke-width="5"/>
  <path d="M-56 0H56" stroke="#24415D" stroke-width="5"/>
  <circle cx="-16" cy="-8" r="4.5" fill="#24415D"/>
  <circle cx="16" cy="-8" r="4.5" fill="#24415D"/>
  <path d="M-2 10C8 18 20 18 30 10" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Quilt! Q is for Quilt! I am a cozy blanket made from many soft pieces stitched together. My squares can be red, blue, yellow, green, or covered with tiny flowers and stars. I rest on beds, couches, and laps during quiet story time. When nights feel cool, I wrap around sleepy shoulders and toes. I feel warm, smooth, and comforting, like a long hug. Sometimes a quilt becomes a picnic blanket in the grass. Sometimes it becomes a fort roof for whispery games. Snuggle, tuck, yawn! Can you hug yourself and say Quilt? I am patchy, peaceful, and made to keep you comfy.
'@.Trim()
  }
  [ordered]@{
    letter = 'R'
    word = 'Rabbit'
    slug = 'r-rabbit'
    alt = 'White rabbit face with long ears'
    bg = '#F8F7FF'
    soft = '#EAE6FF'
    glow = '#D9D1FF'
    accent = '#A89BFF'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 0)">
  <ellipse cx="-24" cy="-68" rx="18" ry="44" fill="#FFFFFF" stroke="#24415D" stroke-width="6"/>
  <ellipse cx="24" cy="-68" rx="18" ry="44" fill="#FFFFFF" stroke="#24415D" stroke-width="6"/>
  <ellipse cx="-24" cy="-70" rx="8" ry="26" fill="#FFC9DA"/>
  <ellipse cx="24" cy="-70" rx="8" ry="26" fill="#FFC9DA"/>
  <circle cx="0" cy="10" r="54" fill="#FFFFFF" stroke="#24415D" stroke-width="6"/>
  <circle cx="-16" cy="4" r="4.5" fill="#24415D"/>
  <circle cx="16" cy="4" r="4.5" fill="#24415D"/>
  <path d="M0 16L8 24H-8Z" fill="#F59BB1"/>
  <path d="M0 24C6 32 18 32 24 24" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M0 24C-6 32 -18 32 -24 24" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Rabbit! R is for Rabbit! I have long ears, twitchy whiskers, and soft hopping feet. My nose wiggles, wiggles, wiggles when I smell fresh grass or a crunchy carrot. I like gardens, clover patches, and quiet shady spots. Hop, hop, hop! I can move quickly, then pause very still to listen. My fur feels soft, and my tail is a little puff of fluff. Sometimes I nibble leaves. Sometimes I hide behind tall plants and peek out. Can you make two tall ears with your fingers and say Rabbit? I am gentle, speedy, and pleased to hop along beside you.
'@.Trim()
  }
  [ordered]@{
    letter = 'S'
    word = 'Sun'
    slug = 's-sun'
    alt = 'Golden smiling sun with warm rays'
    bg = '#FFF8D7'
    soft = '#FFEFB0'
    glow = '#FFD166'
    accent = '#FFB703'
    trim = '#FF7B54'
    art = @'
<g transform="translate(0 4)">
  <circle cx="0" cy="0" r="46" fill="#FFD24D" stroke="#24415D" stroke-width="6"/>
  <path d="M0 -84V-56" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M0 84V56" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M-84 0H-56" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M84 0H56" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M-60 -60L-40 -40" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M60 -60L40 -40" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M-60 60L-40 40" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M60 60L40 40" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <circle cx="-14" cy="-4" r="4.5" fill="#24415D"/>
  <circle cx="14" cy="-4" r="4.5" fill="#24415D"/>
  <path d="M-2 16C8 24 20 24 30 16" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Sun! S is for Sun! I rise in the morning and paint the sky with warm gold light. I help flowers open, birds wake up, and sleepy houses brighten. My rays stretch over playgrounds, puddles, and tall trees. On some days I feel gentle. On some days I feel hot, hot, hot, so hats and water help everyone stay comfy. I sparkle on windows, dance on lakes, and make shadows follow little feet. Shine, glow, warm! Can you spread your fingers wide like sun rays and say Sun? I am bright, cheerful, and happy to light your day.
'@.Trim()
  }
  [ordered]@{
    letter = 'T'
    word = 'Tree'
    slug = 't-tree'
    alt = 'Friendly green tree with a sturdy trunk'
    bg = '#EEFBEA'
    soft = '#D7F3C9'
    glow = '#A8DE8A'
    accent = '#59B54C'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 8)">
  <rect x="-18" y="18" width="36" height="66" rx="16" fill="#A76C3A" stroke="#24415D" stroke-width="6"/>
  <circle cx="-34" cy="2" r="34" fill="#67C266" stroke="#24415D" stroke-width="6"/>
  <circle cx="0" cy="-24" r="40" fill="#7AD06A" stroke="#24415D" stroke-width="6"/>
  <circle cx="34" cy="2" r="34" fill="#67C266" stroke="#24415D" stroke-width="6"/>
  <circle cx="-12" cy="-4" r="4.5" fill="#24415D"/>
  <circle cx="18" cy="-4" r="4.5" fill="#24415D"/>
  <path d="M0 16C10 24 22 24 32 16" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <circle cx="-42" cy="-22" r="8" fill="#FFD166" stroke="#24415D" stroke-width="4"/>
  <circle cx="46" cy="-10" r="8" fill="#FFD166" stroke="#24415D" stroke-width="4"/>
</g>
'@
    story = @'
Hi! I'm Tree! T is for Tree! I stand tall with roots tucked deep in the ground. My trunk is strong, my branches reach up high, and my leaves wave hello in the wind. Birds rest in me. Squirrels scurry around me. On warm days I make cool shade for people and pets below. In spring I may grow blossoms. In summer I grow greener and fuller. In autumn my leaves can twirl down in red, yellow, or orange. Rustle, sway, whisper! Can you stretch your arms up like branches and say Tree? I am sturdy, leafy, and glad to grow with you.
'@.Trim()
  }
  [ordered]@{
    letter = 'U'
    word = 'Umbrella'
    slug = 'u-umbrella'
    alt = 'Colorful umbrella with a curved handle'
    bg = '#EEF7FF'
    soft = '#D6ECFF'
    glow = '#A8D6FF'
    accent = '#5C9DFF'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 4)">
  <path d="M-72 8C-56 -34 -28 -58 0 -58C28 -58 56 -34 72 8C52 -4 34 -4 18 8C8 -2 -8 -2 -18 8C-34 -4 -52 -4 -72 8Z" fill="#5C9DFF" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <path d="M0 -58V58" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M0 58C0 80 20 82 24 68" fill="none" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <circle cx="-16" cy="-10" r="4.5" fill="#24415D"/>
  <circle cx="16" cy="-10" r="4.5" fill="#24415D"/>
  <path d="M-2 8C8 16 20 16 30 8" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M-36 -8V10" stroke="#FFD166" stroke-width="6" stroke-linecap="round"/>
  <path d="M36 -8V10" stroke="#FFD166" stroke-width="6" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Umbrella! U is for Umbrella! I pop open with a whoosh when rainy clouds arrive. My top is wide and round, and my handle curves like a friendly hook. Raindrops tap, tap, tap on me while I keep heads and shoulders drier below. Some umbrellas are striped. Some are dotted. Some are every color in the rainbow. I like puddle walks, rainy songs, and splashy boots. When the sun comes back, I fold up neatly and wait for the next shower. Open, close, spin! Can you lift one arm like an umbrella handle and say Umbrella? I am bright, helpful, and ready for rainy-day fun.
'@.Trim()
  }
)

$letters += @(
  [ordered]@{
    letter = 'H'
    word = 'Hat'
    slug = 'h-hat'
    alt = 'Blue hat with a cheerful smile'
    bg = '#E9F7FF'
    soft = '#C8EBFF'
    glow = '#99D8FF'
    accent = '#3A86FF'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 12)">
  <path d="M-48 10C-48 -46 -22 -74 0 -74C22 -74 48 -46 48 10Z" fill="#5AA5FF" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <path d="M-88 16C-70 0 -42 -6 0 -6C42 -6 70 0 88 16C70 28 42 34 0 34C-42 34 -70 28 -88 16Z" fill="#7CC6FF" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <rect x="-22" y="-44" width="44" height="20" rx="10" fill="#FFD166" stroke="#24415D" stroke-width="6"/>
  <circle cx="-16" cy="2" r="4.5" fill="#24415D"/>
  <circle cx="16" cy="2" r="4.5" fill="#24415D"/>
  <path d="M-2 18C8 26 20 26 30 18" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Hat! H is for Hat! I sit on top of your head and come along on adventures. Some days I am floppy and shady. Some days I am snug and warm. I help block bright sunshine, and sometimes I keep raindrops off your hair. I can be red, blue, stripy, or dotted with stars. I like playgrounds, parades, dress-up time, and silly mirror smiles. Plop on, tip up, twirl around! A hat can make a day feel fancy or funny. Can you tap the top of your head and say Hat? I am cheerful, helpful, and ready for one more happy outing.
'@.Trim()
  }
  [ordered]@{
    letter = 'I'
    word = 'Ice Cream'
    slug = 'i-ice-cream'
    alt = 'Pink ice cream scoop on a cone with a smile'
    bg = '#FFF0F6'
    soft = '#FFD8E8'
    glow = '#FFBDD7'
    accent = '#FF77AA'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 2)">
  <path d="M-26 6H26L16 78H-16Z" fill="#E8B35F" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <path d="M-10 6L8 78" stroke="#C88D36" stroke-width="4"/>
  <path d="M10 6L-8 78" stroke="#C88D36" stroke-width="4"/>
  <path d="M-46 -4C-46 -34 -24 -58 2 -58C22 -72 56 -58 56 -20C56 2 42 18 20 18H-20C-34 18 -46 8 -46 -4Z" fill="#FF9BC2" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <circle cx="-12" cy="-10" r="4.5" fill="#24415D"/>
  <circle cx="18" cy="-10" r="4.5" fill="#24415D"/>
  <path d="M-2 8C8 16 20 16 30 8" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <circle cx="-22" cy="10" r="6" fill="#FFC4D9"/>
  <circle cx="34" cy="10" r="6" fill="#FFC4D9"/>
</g>
'@
    story = @'
Hi! I'm Ice Cream! I is for Ice Cream! I am cold, creamy, and extra fun on a warm day. I can sit in a cone or a little cup. My scoops might be vanilla, chocolate, strawberry, or swirly rainbow. When the sun peeks down, I get drippy very fast, so lick, lick, lick! I smell sweet, and I melt into soft, chilly ribbons. I love birthdays, park benches, and giggles after dinner. Sometimes I wear sprinkles on top like tiny confetti. Can you pretend to lick a cone and say Ice Cream? I am frosty, tasty, and here to make snack time feel like a party.
'@.Trim()
  }
  [ordered]@{
    letter = 'J'
    word = 'Juice'
    slug = 'j-juice'
    alt = 'Orange juice box with a straw and a smile'
    bg = '#FFF6E3'
    soft = '#FFE6B4'
    glow = '#FFD67A'
    accent = '#FFB703'
    trim = '#FF7B54'
    art = @'
<g transform="translate(0 10)">
  <rect x="-44" y="-48" width="88" height="116" rx="18" fill="#FFA94D" stroke="#24415D" stroke-width="6"/>
  <path d="M-28 -48H28L18 -70H-18Z" fill="#FFD166" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <path d="M20 -64L52 -94" fill="none" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M52 -94C66 -92 72 -74 58 -66" fill="none" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <circle cx="-16" cy="-4" r="4.5" fill="#24415D"/>
  <circle cx="16" cy="-4" r="4.5" fill="#24415D"/>
  <path d="M-2 14C8 22 20 22 30 14" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <circle cx="0" cy="38" r="18" fill="#FFD166" stroke="#24415D" stroke-width="6"/>
  <path d="M-10 38H10" stroke="#24415D" stroke-width="4" stroke-linecap="round"/>
  <path d="M0 28V48" stroke="#24415D" stroke-width="4" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Juice! J is for Juice! I am fruity, bright, and ready for a happy slurp. I might be squeezed from oranges, apples, grapes, or berries. I pour into a cup with a splashy glug, and I sparkle in the light. Sometimes I taste sweet. Sometimes I taste a little tangy too. A straw can make me go sip, sip, sip all the way down. I like breakfast tables, picnic lunches, and tiny hands holding a cup carefully. Cool juice can feel refreshing after a run or a dance. Can you pretend to sip and say Juice? I am juicy, cheerful, and full of sunny flavor.
'@.Trim()
  }
  [ordered]@{
    letter = 'K'
    word = 'Kite'
    slug = 'k-kite'
    alt = 'Colorful kite with bows on its tail'
    bg = '#EEF9FF'
    soft = '#D7F1FF'
    glow = '#AFE4FF'
    accent = '#3ABEFF'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 6)">
  <path d="M0 -78L52 0L0 78L-52 0Z" fill="#5CC8FF" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <path d="M0 -78L0 78" stroke="#24415D" stroke-width="5"/>
  <path d="M-52 0H52" stroke="#24415D" stroke-width="5"/>
  <path d="M0 -78L52 0" stroke="#FFD166" stroke-width="6"/>
  <path d="M0 -78L-52 0" stroke="#FF7B54" stroke-width="6"/>
  <circle cx="-14" cy="-6" r="4.5" fill="#24415D"/>
  <circle cx="14" cy="-6" r="4.5" fill="#24415D"/>
  <path d="M-2 14C8 22 18 22 28 14" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M0 78C18 98 12 118 30 138C42 152 34 168 54 186" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M18 104L34 118L20 132L6 118Z" fill="#FFD166" stroke="#24415D" stroke-width="4" stroke-linejoin="round"/>
  <path d="M34 148L50 162L36 176L22 162Z" fill="#FF7B54" stroke="#24415D" stroke-width="4" stroke-linejoin="round"/>
</g>
'@
    story = @'
Hi! I'm Kite! K is for Kite! I love windy days and wide open skies. My paper body stretches like a diamond, and my tail dances behind me with little bows. When a breeze lifts me up, I swoop, flutter, and climb higher. The string below keeps me close to my friend on the ground. I like parks, beaches, and grassy hills where the air feels busy and bright. Sometimes I dip low. Sometimes I zip way up near the clouds. Swish, tug, flutter! Can you lift your arms up high and say Kite? I am floaty, colorful, and thrilled to twirl in the sky with you.
'@.Trim()
  }
  [ordered]@{
    letter = 'L'
    word = 'Lion'
    slug = 'l-lion'
    alt = 'Golden lion face with a fluffy mane'
    bg = '#FFF4DA'
    soft = '#FFE7A8'
    glow = '#FFD166'
    accent = '#F4A300'
    trim = '#FF7B54'
    art = @'
<g transform="translate(0 4)">
  <circle cx="0" cy="0" r="66" fill="#D88920" stroke="#24415D" stroke-width="6"/>
  <circle cx="0" cy="4" r="46" fill="#FFCC74" stroke="#24415D" stroke-width="6"/>
  <circle cx="-18" cy="-4" r="4.5" fill="#24415D"/>
  <circle cx="18" cy="-4" r="4.5" fill="#24415D"/>
  <path d="M0 12L8 24H-8Z" fill="#A86C35"/>
  <path d="M-2 24C8 34 20 34 30 24" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M-2 24C-12 34 -24 34 -34 24" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <circle cx="-28" cy="18" r="6" fill="#F5B29A"/>
  <circle cx="28" cy="18" r="6" fill="#F5B29A"/>
</g>
'@
    story = @'
Hi! I'm Lion! L is for Lion! I have a fluffy mane around my face like a golden sun. My paws are big, but I can walk quietly through tall grass. When I want to speak, I let out a grand roar, but I also rest and blink in the warm shade. I like breezy plains, napping in the afternoon, and staying close to my family. My tail swishes when flies buzz nearby. I look strong, but I can be gentle too. Can you make a tiny roar and say Lion? I am brave, bright, and proud to share my sunny smile with you.
'@.Trim()
  }
  [ordered]@{
    letter = 'M'
    word = 'Moon'
    slug = 'm-moon'
    alt = 'Smiling crescent moon with stars'
    bg = '#EDF0FF'
    soft = '#D8DEFF'
    glow = '#BAC6FF'
    accent = '#7C8BFF'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 4)">
  <path d="M20 -62C-24 -62 -60 -26 -60 18C-60 58 -30 88 10 88C40 88 66 72 80 46C62 54 44 52 28 44C-8 26 -20 -16 6 -48C10 -54 14 -58 20 -62Z" fill="#FFF3B0" stroke="#24415D" stroke-width="6" stroke-linejoin="round"/>
  <circle cx="-10" cy="-6" r="4.5" fill="#24415D"/>
  <circle cx="18" cy="-2" r="4.5" fill="#24415D"/>
  <path d="M0 16C10 24 24 24 34 16" fill="none" stroke="#24415D" stroke-width="5" stroke-linecap="round"/>
  <path d="M70 -48L76 -30L94 -24L76 -18L70 0L64 -18L46 -24L64 -30Z" fill="#FFD166" stroke="#24415D" stroke-width="4" stroke-linejoin="round"/>
  <path d="M-56 -52L-50 -36L-34 -30L-50 -24L-56 -8L-62 -24L-78 -30L-62 -36Z" fill="#FFD166" stroke="#24415D" stroke-width="4" stroke-linejoin="round"/>
</g>
'@
    story = @'
Hi! I'm Moon! M is for Moon! I glow in the night sky when the day gets sleepy. Sometimes I look round and full. Sometimes I look like a silver banana. I peek above rooftops, trees, and clouds while stars twinkle all around me. My light feels calm and soft, like a bedtime whisper. Owls hoot, crickets chirp, and children yawn when I shine high overhead. I watch over quiet streets and cozy beds. Shine, shimmer, glow! Can you point up high and say Moon? I am peaceful, dreamy, and happy to brighten your nighttime sky.
'@.Trim()
  }
  [ordered]@{
    letter = 'N'
    word = 'Nest'
    slug = 'n-nest'
    alt = 'Cozy bird nest with little eggs'
    bg = '#FFF5EA'
    soft = '#F6DFC4'
    glow = '#EFC48B'
    accent = '#C98A4B'
    trim = '#FFD166'
    art = @'
<g transform="translate(0 16)">
  <ellipse cx="0" cy="28" rx="70" ry="32" fill="#C58B52" stroke="#24415D" stroke-width="6"/>
  <path d="M-64 18C-40 -10 40 -10 64 18" fill="#D9A16B" stroke="#24415D" stroke-width="6" stroke-linecap="round"/>
  <path d="M-58 28C-26 8 26 8 58 28" fill="none" stroke="#9A6233" stroke-width="5" stroke-linecap="round"/>
  <path d="M-54 36C-18 18 18 18 54 36" fill="none" stroke="#9A6233" stroke-width="5" stroke-linecap="round"/>
  <ellipse cx="-18" cy="8" rx="16" ry="22" fill="#FFF7E8" stroke="#24415D" stroke-width="5"/>
  <ellipse cx="18" cy="8" rx="16" ry="22" fill="#FFF7E8" stroke="#24415D" stroke-width="5"/>
  <circle cx="-20" cy="6" r="3.5" fill="#24415D"/>
  <circle cx="-10" cy="6" r="3.5" fill="#24415D"/>
  <path d="M-22 18C-16 22 -8 22 -4 18" fill="none" stroke="#24415D" stroke-width="4" stroke-linecap="round"/>
</g>
'@
    story = @'
Hi! I'm Nest! N is for Nest! I am a tiny home made from twigs, grass, leaves, and soft little feathers. Birds weave me together one piece at a time, tuck and twist, tuck and twist. I sit safely in a tree branch while the breeze rocks me very gently. Sometimes I hold smooth eggs. Sometimes I hold fluffy baby birds waiting for breakfast chirps. I may look simple, but I am warm, snug, and full of love. Rain taps nearby, leaves whisper overhead, and I keep my little family cozy. Can you cup your hands like a nest and say Nest? I am gentle, careful, and proud to be a safe place to rest.
'@.Trim()
  }
)

$svgTemplate = @'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 320 240" role="img" aria-labelledby="title desc">
  <title>{0}</title>
  <desc>{1}</desc>
  <defs>
    <linearGradient id="bg" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="{2}"/>
      <stop offset="100%" stop-color="{3}"/>
    </linearGradient>
  </defs>
  <rect width="320" height="240" rx="36" fill="url(#bg)"/>
  <circle cx="60" cy="52" r="34" fill="{4}" opacity="0.4"/>
  <circle cx="270" cy="44" r="20" fill="{5}" opacity="0.16"/>
  <circle cx="244" cy="76" r="10" fill="{5}" opacity="0.12"/>
  <path d="M20 186C72 148 118 150 168 182C218 214 264 214 300 182V240H20Z" fill="#FFFFFF" opacity="0.42"/>
  <g transform="translate(42 38)">
    <circle r="22" fill="{6}" stroke="#24415D" stroke-width="5"/>
    <text x="0" y="8" text-anchor="middle" font-family="Trebuchet MS, Arial Rounded MT Bold, sans-serif" font-size="28" font-weight="700" fill="#FFFFFF">{7}</text>
  </g>
  <g transform="translate(160 128)">
{8}
  </g>
  <g fill="{9}" opacity="0.82">
    <circle cx="256" cy="74" r="5"/>
    <circle cx="274" cy="92" r="4"/>
    <circle cx="252" cy="102" r="3.5"/>
  </g>
</svg>
'@

foreach ($item in $letters) {
  $svg = [string]::Format(
    $svgTemplate,
    $item.word,
    $item.alt,
    $item.bg,
    $item.soft,
    $item.glow,
    $item.accent,
    $item.accent,
    $item.letter,
    $item.art.TrimEnd(),
    $item.trim
  )

  Write-Utf8NoBom -Path ("assets/images/{0}.svg" -f $item.slug) -Content $svg
}

$json = $letters | ForEach-Object {
  [ordered]@{
    letter = $_.letter
    word = $_.word
    image = "assets/images/$($_.slug).svg"
    alt = $_.alt
    story = $_.story
  }
} | ConvertTo-Json -Depth 4

Write-Utf8NoBom -Path 'data/letters.json' -Content $json
