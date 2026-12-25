# Everything that GitHub lets only the owner do, for every repository, in one go.
#
#     irm https://raw.githubusercontent.com/Mustafa-elsherif/Mustafa-elsherif/setup/setup.ps1 | iex
#
# It needs GitHub CLI, signed in (gh auth login). It takes about ten minutes, and running it twice does no harm:
# a release that is there is left alone, and an About that is written is not written over, except where a project has changed.
$owner = 'Mustafa-elsherif'
$ErrorActionPreference = 'Continue'

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-Host 'GitHub CLI is missing. Run: winget install GitHub.cli   then: gh auth login' -ForegroundColor Red
    return
}
gh auth status
if ($LASTEXITCODE -ne 0) { Write-Host 'Sign in first: gh auth login' -ForegroundColor Red; return }

function Step($what, [scriptblock]$do) {
    Write-Host "  $what" -ForegroundColor Cyan
    & $do 2>&1 | ForEach-Object { "    $_" }
}

# Pages built by the repository's own workflow: create the site, or switch an existing one, then publish.
function Pages-From-Actions($repo) {
    gh api -X POST "repos/$owner/$repo/pages" -f 'build_type=workflow' *> $null
    if ($LASTEXITCODE -ne 0) { gh api -X PUT "repos/$owner/$repo/pages" -f 'build_type=workflow' }
    gh workflow run pages.yml --repo "$owner/$repo" --ref main
}

function Release($repo, $tag, $notes, $files = @()) {
    gh release view $tag --repo "$owner/$repo" *> $null
    if ($LASTEXITCODE -eq 0) { "$tag is already there"; return }
    $file = Join-Path $env:TEMP "$repo-$tag.md"
    [IO.File]::WriteAllText($file, $notes)
    gh release create $tag --repo "$owner/$repo" --title $tag --notes-file $file --target main @files
}

# ---------------------------------------------------------------- thaghra-cve
Write-Host 'thaghra-cve' -ForegroundColor Yellow
Step 'About and topics' { gh repo edit "$owner/thaghra-cve" --description 'Ranks newly published CVEs by the chance they will be exploited, judged on the day they appear, with an MCP server' --homepage 'https://mustafa-elsherif.github.io/thaghra-cve/' --add-topic 'cve,vulnerability-management,exploit-prediction,kev,nvd,cybersecurity,machine-learning,mcp,threat-intelligence,python' }
Step 'Pages from GitHub Actions' { Pages-From-Actions 'thaghra-cve' }
Step 'Private security reports' { gh api -X PUT "repos/$owner/thaghra-cve/private-vulnerability-reporting" }
Step 'First release' { Release 'thaghra-cve' 'v0.1.0' @'
First release: pinned NVD and KEV sources with checksums; day-one records; a logistic model with a calibration table of at least 50 CVEs per step; evaluation on 2024 against CVSS, vendor history and ablations, and a recent check on 2025 and 2026; the `score`, `rank` and `serve-mcp` commands; a browser scorer checked against Python; and the watch page.

The leak through CISA's later CVSS scores was found and removed before release.
'@ }

# ---------------------------------------------------------------- rass-gpu
Write-Host 'rass-gpu' -ForegroundColor Yellow
Step 'About and topics' { gh repo edit "$owner/rass-gpu" --description 'Replays Alibaba''s GPU cluster trace under six schedulers and measures the GPUs that fragmentation leaves idle' --homepage 'https://mustafa-elsherif.github.io/rass-gpu/' --add-topic 'gpu-scheduling,cluster-scheduling,fragmentation,cloud-computing,kubernetes,alibaba-cluster-trace,simulation,c,python,ai-infrastructure' }
Step 'Pages from GitHub Actions' { Pages-From-Actions 'rass-gpu' }
Step 'Private security reports' { gh api -X PUT "repos/$owner/rass-gpu/private-vulnerability-reporting" }
Step 'First release' { Release 'rass-gpu' 'v0.1.0' @'
First release: the pinned Alibaba 2023 GPU trace; a C simulator with random, best fit, dot product, GPU packing, clustering and FGD, checked against a Python reference and under sanitizers; ten-seed results on five mixes; the test of what FGD must know about the mix, and how many arrivals it needs to learn it; the `fetch`, `run` and `compare` commands; and the replay page.
'@ }

# ---------------------------------------------------------------- rasad-soc
Write-Host 'rasad-soc' -ForegroundColor Yellow
Step 'About and topics' { gh repo edit "$owner/rasad-soc" --description 'Replays 99 recorded attacks through SigmaHQ''s 2,425 rules, measures what they catch, and ranks which alert to read first' --homepage 'https://mustafa-elsherif.github.io/rasad-soc/' --add-topic 'sigma,detection-engineering,soc,alert-triage,mitre-attack,threat-detection,windows-event-logs,siem,cybersecurity,python' }
Step 'Pages from GitHub Actions' { Pages-From-Actions 'rasad-soc' }
Step 'Private security reports' { gh api -X PUT "repos/$owner/rasad-soc/private-vulnerability-reporting" }
Step 'First release' { Release 'rasad-soc' 'v0.1.0' @'
First release: a Sigma engine with the common modifiers and full conditions; the mapping of Windows events to Sigma log sources; a reader for both OTRF log shapes; the replay of 2,425 rules over 99 recordings; the evaluation of detection by tactic and of five alert orders; the `fetch` and `scan` commands; and the watch page.
'@ }

# ---------------------------------------------------------------- sahaba-cloud
Write-Host 'sahaba-cloud' -ForegroundColor Yellow
Step 'About and topics' { gh repo edit "$owner/sahaba-cloud" --description 'Keep-alive policies for serverless functions, replayed over 14 days of Azure Functions traffic' --homepage 'https://mustafa-elsherif.github.io/sahaba-cloud/' --add-topic 'serverless,cold-start,faas,azure-functions,cloud-computing,simulation,keep-alive,systems-research,c,python' }
Step 'Pages from GitHub Actions' { Pages-From-Actions 'sahaba-cloud' }
Step 'Private security reports' { gh api -X PUT "repos/$owner/sahaba-cloud/private-vulnerability-reporting" }
Step 'First release' { Release 'sahaba-cloud' 'v0.1.0' @'
First release: the pinned fetch and preparation of Azure's 2019 functions trace; a C simulator of fixed, hybrid histogram and per-app tuned keep-alive policies with a Python mirror; the evaluation over the second week by trigger and call rate; the `fetch`, `prepare`, `run` and `compare` commands; and the page.
'@ }

# ---------------------------------------------------------------- misr-mcp
Write-Host 'misr-mcp' -ForegroundColor Yellow
Step 'About and topics' { gh repo edit "$owner/misr-mcp" --description 'Egypt''s rooftop solar, governorate by governorate, as MCP tools an AI agent can call in Arabic or English' --homepage 'https://mustafa-elsherif.github.io/misr-mcp/' --add-topic 'mcp,model-context-protocol,ai-agents,solar-energy,photovoltaic,egypt,nasa-power,renewable-energy,arabic,python' }
Step 'Pages from GitHub Actions' { Pages-From-Actions 'misr-mcp' }
Step 'Private security reports' { gh api -X PUT "repos/$owner/misr-mcp/private-vulnerability-reporting" }
Step 'First release' { Release 'misr-mcp' 'v0.1.0' @'
First release: five read-only MCP tools over a bundle of 5,535 simulated years for Egypt's 27 governorates; NOAA solar position and a PVWatts-style system model checked against pvlib; Arabic and English governorate names; the `serve`, `estimate` and `compare` commands; a container; and the page.
'@ }

# ---------------------------------------------------------------- isnad
Write-Host 'isnad' -ForegroundColor Yellow
Step 'Pages from GitHub Actions' { Pages-From-Actions 'isnad' }
Step 'Release v0.2.0' { Release 'isnad' 'v0.2.0' @'
- Three books about Egypt, from OpenITI: al-Baghdadi's *al-Ifada wa-l-I'tibar*, al-Maqrizi's *Khitat* and al-Suyuti's
  *Husn al-Muhadara*, 904,000 words. Every quote is cited by volume and page.
- `isnad ask` and the other commands take a book, a folder of books, or a `.jsonl` collection.
- Rankers for old books, trained on questions that the books' own chapters answer. On fifty unseen questions about
  Egypt, the first quote holds the answer 52% of the time, against 36% for the ranker trained on modern text.
- The page is new: it asks the books in the browser, with the same engine written again in JavaScript, and shows the
  chain of the quote, the printed page around it, and other places in the margin. Both engines give the same answers
  to all 715 test questions, and CI checks this.
- Old books' dates, written-out numbers and names are recognised.
- Removed the latent vectors, which added nothing. Asking needs only NumPy and SciPy.
- Fixed: "he built" and "son of" were the same stem.
'@ }

# ---------------------------------------------------------------- nawah-llm
Write-Host 'nawah-llm' -ForegroundColor Yellow
Step 'Pages from GitHub Actions' { Pages-From-Actions 'nawah-llm' }
Step 'Release v0.2.0' { Release 'nawah-llm' 'v0.2.0' @'
- Trained again, on eight histories of Egypt from the OpenITI corpus, three times the text of 0.1.0. The weights are now CC BY-NC-SA 4.0, for non-commercial use.
- `read_chronicles` reads OpenITI books; `train.py --resume` goes on after a stop; `make_parity.py` writes the cases the browser engine must reproduce.
- The page was rewritten around the chronicles, with a photograph of the Roda Nilometer and local typefaces.
- The question-answering experiment, which did not work, was removed with the text it belonged to. It remains in the history and in release 0.1.0.
'@ }

# ---------------------------------------------------------------- basira-vision
Write-Host 'basira-vision' -ForegroundColor Yellow
Step 'Pages from GitHub Actions' { Pages-From-Actions 'basira-vision' }
Step 'Release v0.2.0' { Release 'basira-vision' 'v0.2.0' @'
- Redesign the page as a calligraphy practice book, with Aref Ruqaa and Amiri served from the page.
- Read the drawing's transparency, show the first three letters as bars, and number them in Arabic digits.
- Show the 28 letters as a grid of results.
- Check the page in a browser on a phone and a desk screen with outside requests refused.
- Credit the photographs and typefaces.
'@ }

# ---------------------------------------------------------------- rafid-data
Write-Host 'rafid-data' -ForegroundColor Yellow
Step 'Release v0.2.0' { Release 'rafid-data' 'v0.2.0' @'
- The build report lists each of the five header layouts with its columns, files, rows and dates.
- New dashboard: a survey sheet of the Nile Delta, with the layouts drawn as streams that meet in one channel, a grid of the last 12 weeks, local IBM Plex typefaces and a real satellite photograph.
- A browser check opens the dashboard on a phone and a desk screen with every outside request refused.
'@ }

# ---------------------------------------------------------------- hares-mcp
Write-Host 'hares-mcp' -ForegroundColor Yellow
Step 'Homepage' { gh repo edit "$owner/hares-mcp" --homepage 'https://mustafa-elsherif.github.io/hares-mcp/' }
Step 'Pages from GitHub Actions' { Pages-From-Actions 'hares-mcp' }
Step 'Release v0.2.0' { Release 'hares-mcp' 'v0.2.0' @'
- A public page replays eight sessions recorded from the real guard, the twenty attack texts and the rules file. `scripts/record_sessions.py` writes it and `tests/test_sessions.py` fails if it drifts from the guard.
- A browser check opens the page on a phone and a desk screen with every outside request refused, and a workflow publishes it.
'@ }

# ---------------------------------------------------------------- masnaa-factory
Write-Host 'masnaa-factory' -ForegroundColor Yellow
Step 'Release v0.2.0' { Release 'masnaa-factory' 'v0.2.0' @'
- The line monitor sits over a real photograph of a CNC mill, with Barlow served from the page, steel nameplates on the machines and a hazard band on any machine in alarm.
- The browser check runs on the system Chrome and checks that the photograph and typeface load.
'@ }

# ---------------------------------------------------------------- hasad-agri
Write-Host 'hasad-agri' -ForegroundColor Yellow
Step 'Release v0.2.0' { Release 'hasad-agri' 'v0.2.0' @'
- The explorer sits over a real photograph of a wheat harvest in Egypt, with Fraunces and Karla served from the page instead of system fonts.
- The browser check runs on the system Chrome and checks that the photograph and typefaces load.
'@ }

# ---------------------------------------------------------------- tariq-roads
Write-Host 'tariq-roads' -ForegroundColor Yellow
Step 'Release v0.2.0' { Release 'tariq-roads' 'v0.2.0' @'
- The dashboard sits over a real photograph of I-94 traffic at night, with Overpass and Overpass Mono served from the page.
- The page gains a footer with the data, photograph and typeface credits.
- The browser check runs on the system Chrome and checks that the photograph and typefaces load.
'@ }

# ---------------------------------------------------------------- madrasa-learn
Write-Host 'madrasa-learn' -ForegroundColor Yellow
Step 'Release v0.2.0' { Release 'madrasa-learn' 'v0.2.0' @'
- The dashboard sits over a real photograph of the Open University campus, with Crimson Pro and Source Sans 3 served from the page.
- The page gains a footer with the data, photograph and typeface credits.
- The browser check runs on the system Chrome and checks that the photograph and typefaces load.
'@ }

# ---------------------------------------------------------------- souq-commerce
Write-Host 'souq-commerce' -ForegroundColor Yellow
Step 'Release v0.2.0' { Release 'souq-commerce' 'v0.2.0' @'
- The dashboard sits over a real photograph of Khan el-Khalili, with a street sign from the bazaar in the header and El Messiri and Nunito Sans served from the page.
- The page gains a footer with the data, photograph and typeface credits.
- The browser check runs on the system Chrome and checks that the photograph and typefaces load.
'@ }

# ---------------------------------------------------------------- wizara-services
Write-Host 'wizara-services' -ForegroundColor Yellow
Step 'Release v0.2.0' { Release 'wizara-services' 'v0.2.0' @'
- The dashboard sits over a real photograph of a Manhattan street lamp, with Public Sans served from the page.
- The page gains a footer with the data, photograph and typeface credits.
- The browser check runs on the system Chrome and checks that the photograph and typeface load.
'@ }

# ---------------------------------------------------------------- sutna
Write-Host 'sutna' -ForegroundColor Yellow
Step 'About and topics' { gh repo edit "$owner/sutna" --description 'The social network of one university: photos, stories, groups and messages, with real names and no room for abuse' --homepage 'https://mustafa-elsherif.github.io/sutna/' --add-topic 'social-network,university,content-moderation,privacy,egypt,typescript,react,postgresql,row-level-security,capacitor' }
Step 'Release v0.2.0, with the Android demo' {
    $apk = Join-Path $env:TEMP 'sutna-apk-2'
    Remove-Item $apk -Recurse -Force -ErrorAction SilentlyContinue
    $run = gh run list --repo "$owner/sutna" --workflow checks.yml --branch main --status success --limit 1 --json databaseId -q '.[0].databaseId'
    gh run download $run --repo "$owner/sutna" --name sutna-demo-android --dir $apk
    $file = Join-Path $apk 'app-debug.apk'
    $files = @()
    if (Test-Path $file) { Copy-Item $file (Join-Path $apk 'sutna-demo.apk'); $files = @((Join-Path $apk 'sutna-demo.apk')) }
    Release 'sutna' 'v0.2.0' @'
Sutna made again as a social network:

- Posts of up to ten photos, stories with highlights, Explore, groups, events, class books and live messages, in English and Arabic.
- No anonymous posting. University emails are seen by moderators only.
- Every text is checked for insults, threats and indecent words while it is written, in Arabic, in English and in Arabic written with Latin letters, and what is found cannot be sent. Photos are looked at on the device before they leave it. `docs/community.md` says how often both are right and wrong.
- Someone you do not follow can send you one message, and no more until you accept.
- Moderators have reports, members with their university identity, restrictions with a reason, numbers and an audit log.

`sutna-demo.apk` is the demo for Android. It runs on the phone alone and sends nothing anywhere.
'@ $files
}

# ---------------------------------------------------------------- aegis-x
Write-Host 'aegis-x' -ForegroundColor Yellow
Step 'About' { gh repo edit "$owner/aegis-x" --description 'Prepare the words for an emergency call, and work out an incident on the real streets around it. Five languages, a person decides. Research software.' --add-topic 'emergency-response,decision-support,digital-twin,agentic-ai,langgraph,fastapi,react,cairo' }
Step 'Private security reports' { gh api -X PUT "repos/$owner/aegis-x/private-vulnerability-reporting" }
Step 'Release v3.1.0' { Release 'aegis-x' 'v3.1.0' @'
Versions 3.0 and 3.1 together: the interface rebuilt from the start, and an engine that also reads when no language model answers.

- **Incidents on their real streets.** Zones, closures, routes and numbered hospitals are drawn over the streets of the installed city, with their names. No outside map is needed.
- **A new first page**: the plan of central Cairo from 33,981 open building footprints, the call brief on it, and one recorded exercise with its hospitals, patients, ranked plans and timings.
- **Reading without a language model.** Rules take the number of injured, the amount of substance, the vehicles, the time and the kind of incident out of a report in five languages, and write into the ledger the words that each came from.
- Browser tests for the maps, run before every deploy.

This is research software with no connection to an emergency service. Its results are screening estimates and need a person to check them.
'@ }

# ---------------------------------------------------------------- pmsm-restart-demo
Write-Host 'pmsm-restart-demo' -ForegroundColor Yellow
Step 'About and topics' { gh repo edit "$owner/pmsm-restart-demo" --description 'The monitor restarted. How hot is the rotor? A temperature range for a permanent-magnet motor, narrowing minute by minute' --homepage 'https://mustafa-elsherif.github.io/pmsm-restart-demo/' --add-topic 'pmsm,electric-motor,thermal-model,state-estimation,uncertainty,embedded-c,javascript,physics' }
Step 'Private security reports' { gh api -X PUT "repos/$owner/pmsm-restart-demo/private-vulnerability-reporting" }
Step 'Release v1.0.0' { Release 'pmsm-restart-demo' 'v1.0.0' @'
- A chart recorder instead of a form: seven possible starts, the range and the pen on ruled paper, with a slider over the minutes.
- Programmes of up to four hours, built from blocks of load, with a link that holds them.
- Two questions answered in words: when the range is narrow enough, and when even the hottest start is under the magnet limit.
- Logs from a motor, with a measured rotor beside the answer when the file has one.
- The model in C99 for the controller, generated from the same `model.json` and held to the page's answer by a test.
- Arabic and English.
'@ }

# ---------------------------------------------------------------- marsa-suez
Write-Host 'marsa-suez' -ForegroundColor Yellow
Step 'About and topics' { gh repo edit "$owner/marsa-suez" --description 'Ships at the Suez Canal, counted from free satellite pictures, from 2017 to today' --homepage 'https://mustafa-elsherif.github.io/marsa-suez/' --add-topic 'suez-canal,shipping,sentinel-2,remote-sensing,ship-detection,satellite-imagery,open-data,egypt,python,onnx' }
Step 'Pages from GitHub Actions' { Pages-From-Actions 'marsa-suez' }
Step 'Private security reports' { gh api -X PUT "repos/$owner/marsa-suez/private-vulnerability-reporting" }
Step 'First release' { Release 'marsa-suez' 'v0.1.0' @'
First release: ships of 100 m or more in the Suez anchorage and the Bitter Lakes, counted and measured on every Sentinel-2 picture since January 2017. Days of cloud and glare left out. The count of the lakes held against the canal's own yearly transits (correlation 0.95), and 24 windows drawn at random gone through by eye. A page in English and Arabic, and a workflow that counts what is new every Monday.
'@ }

# ---------------------------------------------------------------- sayl-floods
Write-Host 'sayl-floods' -ForegroundColor Yellow
Step 'About and topics' { gh repo edit "$owner/sayl-floods" --description 'Rain on the mountains of Sinai, and where its flood runs through Nuweiba: a flood model in the browser, held against four real floods seen from space' --homepage 'https://mustafa-elsherif.github.io/sayl-floods/' --add-topic 'flash-flood,flood-modelling,shallow-water,hydrology,sentinel-2,digital-elevation-model,sinai,egypt,typescript,python' }
Step 'Pages from GitHub Actions' { Pages-From-Actions 'sayl-floods' }
Step 'Private security reports' { gh api -X PUT "repos/$owner/sayl-floods/private-vulnerability-reporting" }
Step 'First release' { Release 'sayl-floods' 'v0.1.0' @'
First release: a flood solver for the fan of Nuweiba, in Python and in TypeScript, held against problems with known answers and against each other. The basin of Wadi Watir, 3,511 km2 above the mouth. A page where the rain, the ground and the speed of the wadi can be changed, places marked, and banks and channels drawn, in Arabic and English. The model held against four floods that Sentinel-2 saw, and against 450 pairs of clear pictures from 2017 to 2025.

Not a warning system. Depth, time and speed have not been checked against measurements.
'@ }

# ---------------------------------------------------------------- siga-zero
Write-Host 'siga-zero' -ForegroundColor Yellow
Step 'About and topics' { gh repo edit "$owner/siga-zero" --description 'The game Egyptians play in holes in the sand, and a player that learned it alone by playing itself. Endings solved exactly' --homepage 'https://mustafa-elsherif.github.io/siga-zero/' --add-topic 'siga,seega,reinforcement-learning,self-play,alphazero,mcts,board-game,endgame-tablebase,webassembly,cpp,pytorch,egypt' }
Step 'Pages from GitHub Actions' { Pages-From-Actions 'siga-zero' }
Step 'Private security reports' { gh api -X PUT "repos/$owner/siga-zero/private-vulnerability-reporting" }
Step 'First release' { Release 'siga-zero' 'v0.1.0' @'
First release: the rules of siga on five by five; a network and a tree search written by hand in C++; learning by self-play on two processor cores; every board of seven stones or fewer solved backwards, 64 million of them; the measures of strength over the course of learning; and a page to play on, against four levels or against a friend, in Arabic and English.

It has not been tested against masters of the game, and rules differ from place to place.
'@ }

# ---------------------------------------------------------------- every other repository
# Each line: repository | page | topics | About. Only what is empty is filled in.
Write-Host 'every other repository' -ForegroundColor Yellow
$others = @'
axiomyn|https://axiomyn-demo.onrender.com|decision-support,industrial-ai,shadow-mode,rule-engine,machine-learning,python|Fixed rules check what a model proposes, before anyone acts on it
strataforge|https://strataforge-demo.onrender.com|materials-science,concrete,low-carbon,machine-learning,optimization,python|Concrete that is strong enough with less carbon: predictions with ranges, and recipes to test
chronoseed||memory,ai-agents,temporal-data,encryption,local-first,python|A portable memory in one encrypted file that knows when each fact was true
wind-power-demo|https://mustafa-elsherif.github.io/wind-power-demo/|wind-power,forecasting,renewable-energy,machine-learning,time-series|See the wind power forecast in the browser
wind-power-forecasting|https://mustafa-elsherif.github.io/wind-power-demo/|wind-power,forecasting,renewable-energy,machine-learning,time-series,python|Forecasts of wind power, checked against simple rules
TraceHarbor|https://mustafa-elsherif.github.io/TraceHarbor/|mcp,incident-response,observability,logs,python|Read-only MCP server for incident review: which minute did the service go wrong?
GlyphGauge|https://mustafa-elsherif.github.io/GlyphGauge/twintest/|computer-vision,numpy,deep-learning,explainability|A digit network written in NumPy, taken apart in the browser
SanadGrid-EG|https://mustafa-elsherif.github.io/SanadGrid-EG/|egypt,solar-energy,optimization|Solar and battery sizing against recorded station days in Egypt
QamhBalance|https://mustafa-elsherif.github.io/QamhBalance/|egypt,optimization,food-security|Where Egypt could store its wheat, compared across 27 regions
ZellCairo|https://mustafa-elsherif.github.io/ZellCairo/|cairo,gtfs,optimization|Which Greater Cairo bus stops need shade first
QantaraFlow|https://mustafa-elsherif.github.io/QantaraFlow/|suez-canal,forecasting,egypt|Monthly Suez Canal traffic beside capacity scenarios
GrainLens|https://mustafa-elsherif.github.io/GrainLens/|machine-learning,data-science,javascript|Would a closer camera change the bean variety that is predicted?
RigSift|https://mustafa-elsherif.github.io/RigSift/|machine-learning,data-science,javascript|Which hydraulic test cycles should an engineer review first?
StockLoom|https://mustafa-elsherif.github.io/StockLoom/|machine-learning,data-science,javascript|Weekly sales in, a suggested order sheet out
CivicWeft|https://mustafa-elsherif.github.io/CivicWeft/|machine-learning,data-science,javascript|Ask public data a question in Arabic or English and see every source
DocTrellis|https://mustafa-elsherif.github.io/DocTrellis/|machine-learning,data-science,javascript|Search Arabic and English handbooks locally, with the passage quoted
PedalCast|https://mustafa-elsherif.github.io/PedalCast/|machine-learning,data-science,javascript|Hourly bicycle demand, with the peaks that were missed
ApexMind|https://mustafa-elsherif.github.io/ApexMind/|machine-learning,data-science,javascript|A learned driver against a geometric controller, in the browser
splicairn|https://mustafa-elsherif.github.io/splicairn/|machine-learning,data-science,javascript|A local memory for coding agents, with sources and a review queue
Rowglint|https://mustafa-elsherif.github.io/Rowglint/|machine-learning,data-science,javascript|Compare two lists and account for every copy, offline
cuebraid|https://mustafa-elsherif.github.io/cuebraid/|machine-learning,data-science,javascript|Finds form fields with no accessible name and proposes patches
touchlinefold|https://mustafa-elsherif.github.io/touchlinefold/|machine-learning,data-science,javascript|What team ratings could have said about the 2026 World Cup
loupeleaf|https://mustafa-elsherif.github.io/loupeleaf/|machine-learning,data-science,javascript|Why the typical Ideal-cut diamond is cheaper
voltquill|https://mustafa-elsherif.github.io/voltquill/|machine-learning,data-science,javascript|A browser instrument for Arduino voltage readings
kerbfolio|https://mustafa-elsherif.github.io/kerbfolio/|machine-learning,road-safety,classification|How often a recorded road injury is serious
mazeweft|https://mustafa-elsherif.github.io/mazeweft/|pathfinding,algorithms,visualization|Six search algorithms, replayed step by step
relayfinch|https://mustafa-elsherif.github.io/relayfinch/|nlp,text-classification,neural-network|Routes a customer message in the browser
nidarae|https://mustafa-elsherif.github.io/nidarae/|information-retrieval,nlp,maternal-health|A maternal health guide in three languages, with a source for every answer
volition|https://mustafa-elsherif.github.io/volition/|neuroscience,deep-learning,pytorch,transformers|Predicts a choice from neural activity 0.1 s before it is made
larder|https://mustafa-elsherif.github.io/larder/|recommender-system,nlp,search|What to cook with what you have
pharos-demand-intelligence|https://mustafa-elsherif.github.io/pharos-demand-intelligence/|forecasting,time-series,machine-learning|Pharmacy demand, forecast and explained
facet|https://mustafa-elsherif.github.io/facet/|regression,machine-learning,explainability|What a diamond is worth, and why
tenura|https://mustafa-elsherif.github.io/tenura/|classification,shap,machine-learning|Who may leave, and why
skywarden|https://mustafa-elsherif.github.io/skywarden/|computer-vision,yolov8,onnx,object-detection|Finds drones in pictures, in the browser
Mustafa-elsherif|https://mustafa-elsherif.github.io||Profile README for my GitHub.
Mustafa-elsherif.github.io|https://mustafa-elsherif.github.io|portfolio,machine-learning|Personal portfolio: AI, data science and machine learning projects.
'@
foreach ($line in ($others -split "`r?`n")) {
    if (-not $line.Trim()) { continue }
    $repo, $page, $topics, $about = $line.Trim() -split '\|'
    $json = gh api "repos/$owner/$repo" 2>$null | Out-String
    if ($LASTEXITCODE -ne 0) { "  $repo could not be read"; continue }
    $now = $json | ConvertFrom-Json
    $set = @(); $what = @()
    if (-not $now.description) { $set += '--description', $about; $what += 'About' }
    if ($page -and -not $now.homepage) { $set += '--homepage', $page; $what += 'page link' }
    if ($topics -and @($now.topics).Count -eq 0) { $set += '--add-topic', $topics; $what += 'topics' }
    if ($set.Count -eq 0) { '  {0,-28} was complete' -f $repo; continue }
    gh repo edit "$owner/$repo" @set *> $null
    if ($LASTEXITCODE -eq 0) { '  {0,-28} added: {1}' -f $repo, ($what -join ', ') }
    else { Write-Host ('  {0,-28} failed: {1}' -f $repo, ($what -join ', ')) -ForegroundColor Red }
}

Write-Host ''
Write-Host 'What is there now:' -ForegroundColor Green
foreach ($repo in 'thaghra-cve', 'rass-gpu', 'rasad-soc', 'sahaba-cloud', 'misr-mcp', 'isnad', 'nawah-llm', 'basira-vision', 'rafid-data', 'hares-mcp', 'masnaa-factory', 'hasad-agri', 'tariq-roads', 'madrasa-learn', 'souq-commerce', 'wizara-services', 'sutna', 'aegis-x', 'pmsm-restart-demo', 'marsa-suez', 'sayl-floods', 'siga-zero') {
    $tag = gh release view --repo "$owner/$repo" --json tagName -q .tagName 2>$null
    $home_ = gh api "repos/$owner/$repo" -q .homepage 2>$null
    '  {0,-18} {1,-8} {2}' -f $repo, $(if ($tag) { $tag } else { 'none' }), $home_
}
Write-Host ''
Write-Host 'Done. A new page can take a few minutes the first time.' -ForegroundColor Green
