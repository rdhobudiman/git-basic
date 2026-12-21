<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Birokrasi & Tes Kewarasan</title>
  <style>
    :root {
      --bg: #ffffff;
      --surface: #f8fafc;
      --border: #e2e8f0;
      --text: #0f172a;
      --muted: #64748b;
      --primary: #2563eb;
      --primary-hover: #1d4ed8;
      --danger: #ef4444;
      --danger-hover: #dc2626;
      --accent: #f59e0b;
      --success: #10b981;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
      background-color: var(--bg);
      color: var(--text);
      line-height: 1.5;
      min-height: 100vh;
      overflow-x: hidden;
    }

    canvas#confetti {
      position: fixed;
      inset: 0;
      width: 100%;
      height: 100%;
      pointer-events: none;
      z-index: 999;
    }

    .container {
      max-width: 960px;
      margin: 0 auto;
      padding: 2rem 1.25rem 4rem;
    }

    header {
      text-align: center;
      margin-bottom: 2.5rem;
    }

    .badge {
      display: inline-block;
      background: #eff6ff;
      color: var(--primary);
      border: 1px solid #bfdbfe;
      font-size: 0.78rem;
      font-weight: 600;
      padding: 0.3rem 0.8rem;
      border-radius: 999px;
      margin-bottom: 0.75rem;
      letter-spacing: 0.02em;
    }

    h1 {
      font-size: clamp(1.75rem, 4vw, 2.4rem);
      font-weight: 800;
      letter-spacing: -0.02em;
      margin-bottom: 0.5rem;
    }

    header p {
      color: var(--muted);
      max-width: 560px;
      margin: 0 auto;
      font-size: 0.98rem;
    }

    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
      gap: 1.25rem;
    }

    .card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 16px;
      padding: 1.5rem;
      display: flex;
      flex-direction: column;
      gap: 1rem;
      transition: border-color 0.2s ease, transform 0.2s ease;
    }

    .card:hover {
      border-color: #cbd5e1;
    }

    .card-header {
      display: flex;
      align-items: center;
      gap: 0.6rem;
    }

    .card-num {
      width: 28px;
      height: 28px;
      border-radius: 8px;
      display: grid;
      place-items: center;
      font-size: 0.85rem;
      font-weight: 700;
      color: #fff;
      flex-shrink: 0;
    }

    .card h2 {
      font-size: 1.1rem;
      font-weight: 700;
    }

    .card p.desc {
      font-size: 0.9rem;
      color: var(--muted);
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 0.4rem;
      border: none;
      border-radius: 10px;
      padding: 0.65rem 1.1rem;
      font-size: 0.9rem;
      font-weight: 600;
      cursor: pointer;
      transition: transform 0.1s ease, background-color 0.2s ease;
    }

    .btn:active {
      transform: scale(0.97);
    }

    .btn-primary {
      background: var(--primary);
      color: #fff;
    }

    .btn-primary:hover {
      background: var(--primary-hover);
    }

    .btn-outline {
      background: #fff;
      color: var(--text);
      border: 1px solid var(--border);
    }

    .btn-danger {
      background: var(--danger);
      color: #fff;
    }

    .btn-danger:hover {
      background: var(--danger-hover);
    }

    .output-box {
      background: #fff;
      border: 1px dashed #cbd5e1;
      border-radius: 12px;
      padding: 1rem;
      font-size: 0.92rem;
      min-height: 76px;
      display: flex;
      align-items: center;
      justify-content: center;
      text-align: center;
      color: var(--text);
    }

    /* Feature 1: Runaway button */
    .arena {
      position: relative;
      height: 110px;
      background: #fff;
      border: 1px solid var(--border);
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 0.75rem;
      overflow: hidden;
    }

    #btnNo {
      position: relative;
      transition: left 0.15s ease, top 0.15s ease;
    }

    /* Feature 3: Sanity meter */
    .progress-track {
      width: 100%;
      height: 12px;
      background: #e2e8f0;
      border-radius: 999px;
      overflow: hidden;
    }

    .progress-fill {
      height: 100%;
      width: 0%;
      background: linear-gradient(90deg, #10b981, #f59e0b, #ef4444);
      border-radius: 999px;
      transition: width 0.25s ease;
    }

    /* Feature 4: Red button */
    .red-btn-wrap {
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 0.75rem;
      padding: 0.5rem 0;
    }

    #btnRed {
      width: 124px;
      height: 124px;
      border-radius: 50%;
      font-size: 0.95rem;
      font-weight: 800;
      box-shadow: 0 8px 0 #b91c1c, 0 14px 24px rgba(239, 68, 68, 0.25);
      transition: transform 0.08s ease, box-shadow 0.08s ease;
    }

    #btnRed:active {
      transform: translateY(6px);
      box-shadow: 0 2px 0 #b91c1c, 0 6px 12px rgba(239, 68, 68, 0.2);
    }

    .counter-pill {
      font-size: 0.8rem;
      font-weight: 600;
      color: var(--muted);
      background: #fff;
      border: 1px solid var(--border);
      padding: 0.25rem 0.7rem;
      border-radius: 999px;
    }

    footer {
      text-align: center;
      margin-top: 2.5rem;
      font-size: 0.85rem;
      color: var(--muted);
    }
  </style>
</head>
<body>
  <canvas id="confetti"></canvas>

  <div class="container">
    <header>
      <span class="badge">Kementerian Urusan Santai • Form 404</span>
      <h1>Birokrasi &amp; Tes Kewarasan</h1>
      <p>
        Portal resmi tidak resmi untuk menguji kesabaran, menghasilkan alibi darurat,
        dan mengecek apakah kewarasan Anda masih dalam batas normal hari ini.
      </p>
    </header>

    <main class="grid">
      <!-- 1. Tombol Kabur -->
      <section class="card">
        <div class="card-header">
          <div class="card-num" style="background: var(--primary);">1</div>
          <h2>Persetujuan Wajib</h2>
        </div>
        <p class="desc">Apakah Anda setuju bahwa hari ini butuh istirahat dan kopi/teh dingin?</p>
        <div class="arena" id="arena">
          <button class="btn btn-primary" id="btnYes">Setuju Banget</button>
          <button class="btn btn-outline" id="btnNo">Tidak</button>
        </div>
        <div class="output-box" id="agreeOut">Silakan pilih jawaban secara jujur.</div>
      </section>

      <!-- 2. Generator Alibi Darurat -->
      <section class="card">
        <div class="card-header">
          <div class="card-num" style="background: var(--accent);">2</div>
          <h2>Generator Alibi Darurat</h2>
        </div>
        <p class="desc">Butuh alasan logis namun absurd saat telat balas chat atau telat masuk?</p>
        <div class="output-box" id="alibiOut">Klik tombol di bawah untuk mencetak alibi resmi.</div>
        <button class="btn btn-primary" id="btnAlibi" style="background: var(--accent);">
          Buat Alibi Baru
        </button>
      </section>

      <!-- 3. Pemindai Kewarasan -->
      <section class="card">
        <div class="card-header">
          <div class="card-num" style="background: var(--success);">3</div>
          <h2>Pemindai Tingkat Kewarasan</h2>
        </div>
        <p class="desc">Ukur kondisi mental Anda berdasarkan tekanan tugas dan bug misterius.</p>
        <div class="progress-track">
          <div class="progress-fill" id="sanityBar"></div>
        </div>
        <div class="output-box" id="sanityOut">Belum dipindai. Tekan tombol mulai.</div>
        <button class="btn btn-primary" id="btnScan" style="background: var(--success);">
          Mulai Pemindaian
        </button>
      </section>

      <!-- 4. Tombol Merah Terlarang -->
      <section class="card">
        <div class="card-header">
          <div class="card-num" style="background: var(--danger);">4</div>
          <h2>Tombol Merah Terlarang</h2>
        </div>
        <p class="desc">Peringatan keras: mohon <strong>jangan</strong> menekan tombol ini sampai 10 kali.</p>
        <div class="red-btn-wrap">
          <button class="btn btn-danger" id="btnRed">JANGAN<br />DITEKAN</button>
          <span class="counter-pill" id="redCounter">Klik: 0 / 10</span>
        </div>
        <div class="output-box" id="redOut">Patuhlah pada aturan birokrasi.</div>
      </section>
    </main>

    <footer>
      Dibuat untuk hiburan semata. Tidak ada data yang dikirim ke server mana pun.
    </footer>
  </div>

  <script>
    // 1. Persetujuan Wajib (Tombol "Tidak" kabur)
    const arena = document.getElementById('arena');
    const btnNo = document.getElementById('btnNo');
    const btnYes = document.getElementById('btnYes');
    const agreeOut = document.getElementById('agreeOut');
    let dodgeCount = 0;

    function moveNoButton() {
      const rect = arena.getBoundingClientRect();
      const maxX = Math.max(0, rect.width - btnNo.offsetWidth - 20);
      const maxY = Math.max(0, rect.height - btnNo.offsetHeight - 20);
      btnNo.style.position = 'absolute';
      btnNo.style.left = `${Math.floor(Math.random() * maxX) + 10}px`;
      btnNo.style.top = `${Math.floor(Math.random() * maxY) + 10}px`;
      dodgeCount++;
      agreeOut.textContent = `Tombol "Tidak" berhasil menghindar (${dodgeCount}x). Takdir Anda memang setuju.`;
    }

    btnNo.addEventListener('mouseenter', moveNoButton);
    btnNo.addEventListener('click', (e) => {
      e.preventDefault();
      moveNoButton();
    });

    btnYes.addEventListener('click', () => {
      agreeOut.textContent = 'Pengajuan disetujui! Silakan ambil minum dan tarik napas sebentar.';
      btnNo.style.position = 'relative';
      btnNo.style.left = '0px';
      btnNo.style.top = '0px';
    });

    // 2. Generator Alibi Darurat
    const alibis = [
      'Maaf baru balas, tadi HP saya sempat masuk mode introspeksi diri.',
      'Koneksi internet saya sedang menerapkan prinsip social distancing.',
      'Tadi ketiduran 5 menit, tapi ternyata sistem operasi otak saya restart 2 jam.',
      'Lagi negosiasi damai sama error baris ke-42 yang muncul padahal kodenya cuma 30 baris.',
      'Sinyal di sini lagi malu-malu, baru muncul pas tidak dibutuhkan.',
      'Laptop tiba-tiba update sendiri dan menolak diajak kompromi.',
      'Maaf telat, tadi saya tersesat di jalan menuju produktivitas.',
      'Tadi niatnya langsung balas, tapi teringat masih punya tanggungan rebahan.'
    ];
    const alibiOut = document.getElementById('alibiOut');
    document.getElementById('btnAlibi').addEventListener('click', () => {
      const pick = alibis[Math.floor(Math.random() * alibis.length)];
      alibiOut.textContent = `"${pick}"`;
    });

    // 3. Pemindai Kewarasan
    const sanityBar = document.getElementById('sanityBar');
    const sanityOut = document.getElementById('sanityOut');
    const btnScan = document.getElementById('btnScan');

    btnScan.addEventListener('click', () => {
      btnScan.disabled = true;
      sanityOut.textContent = 'Memindai gelombang pikiran...';
      let progress = 0;
      const target = Math.floor(Math.random() * 86) + 15; // 15 - 100
      sanityBar.style.width = '0%';

      const timer = setInterval(() => {
        progress += 5;
        if (progress >= target) {
          progress = target;
          clearInterval(timer);
          btnScan.disabled = false;

          let verdict = '';
          if (target >= 80) {
            verdict = `Kewarasan ${target}%: Sangat prima. Anda mungkin baru saja makan enak.`;
          } else if (target >= 50) {
            verdict = `Kewarasan ${target}%: Stabil, tapi rawan terdistraksi notifikasi.`;
          } else {
            verdict = `Kewarasan ${target}%: Status siaga. Disarankan tutup semua tab dan rebahan.`;
          }
          sanityOut.textContent = verdict;
        }
        sanityBar.style.width = `${progress}%`;
      }, 60);
    });

    // 4. Tombol Merah & Konfeti
    const btnRed = document.getElementById('btnRed');
    const redCounter = document.getElementById('redCounter');
    const redOut = document.getElementById('redOut');
    let clicks = 0;

    const warnings = [
      'Sudah dibilang jangan ditekan.',
      'Serius, tidak ada hadiah di sini.',
      'Anda tipe yang selalu baca tanda "Basah" lalu tetap menyentuh catnya, ya?',
      'Baiklah, tombol ini mulai merasa tidak dihargai.',
      'Setengah jalan! Masih ada waktu untuk berhenti.',
      'Sistem mulai mengeluarkan asap imajiner...',
      'Peringatan terakhir sebelum konfeti tidak terkendali.',
      'Dua klik lagi dan disiplin birokrasi runtuh.',
      'Satu klik lagi... tahan napas.',
      'BOOM! Selamat, rasa penasaran Anda resmi menang!'
    ];

    btnRed.addEventListener('click', () => {
      clicks++;
      if (clicks <= 10) {
        redCounter.textContent = `Klik: ${clicks} / 10`;
        redOut.textContent = warnings[clicks - 1];
        if (clicks === 10) {
          launchConfetti();
        }
      } else {
        clicks = 0;
        redCounter.textContent = 'Klik: 0 / 10';
        redOut.textContent = 'Tombol direset. Silakan coba tahan diri lagi.';
      }
    });

    // Konfeti Canvas sederhana
    const canvas = document.getElementById('confetti');
    const ctx = canvas.getContext('2d');
    let particles = [];
    let animId = null;

    function resizeCanvas() {
      canvas.width = window.innerWidth;
      canvas.height = window.innerHeight;
    }
    window.addEventListener('resize', resizeCanvas);
    resizeCanvas();

    function launchConfetti() {
      const colors = ['#2563eb', '#ef4444', '#f59e0b', '#10b981', '#8b5cf6'];
      for (let i = 0; i < 120; i++) {
        particles.push({
          x: canvas.width / 2,
          y: canvas.height / 2,
          vx: (Math.random() - 0.5) * 14,
          vy: (Math.random() - 0.8) * 14,
          size: Math.random() * 8 + 4,
          color: colors[Math.floor(Math.random() * colors.length)],
          rotation: Math.random() * 360,
          life: 100
        });
      }
      if (!animId) animateConfetti();
    }

    function animateConfetti() {
      ctx.clearRect(0, 0, canvas.width, canvas.height);
      particles = particles.filter((p) => p.life > 0);

      for (const p of particles) {
        p.x += p.vx;
        p.y += p.vy;
        p.vy += 0.25; // gravitasi
        p.rotation += 5;
        p.life -= 1;

        ctx.save();
        ctx.translate(p.x, p.y);
        ctx.rotate((p.rotation * Math.PI) / 180);
        ctx.fillStyle = p.color;
        ctx.globalAlpha = Math.max(0, p.life / 100);
        ctx.fillRect(-p.size / 2, -p.size / 2, p.size, p.size);
        ctx.restore();
      }

      if (particles.length > 0) {
        animId = requestAnimationFrame(animateConfetti);
      } else {
        animId = null;
      }
    }
  </script>
</body>
</html>

