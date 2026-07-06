document.addEventListener('DOMContentLoaded', () => {
    initTheme();
});

function initTheme() {
    const savedTheme = localStorage.getItem('theme');

    if (savedTheme) {
        document.documentElement.setAttribute('data-theme', savedTheme);
    } else {
        // Check system preference
        const prefersDark = window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches;
        if (prefersDark) {
            document.documentElement.setAttribute('data-theme', 'dark');
            localStorage.setItem('theme', 'dark');
        }
    }
}

function toggleTheme() {
    const currentTheme = document.documentElement.getAttribute('data-theme');
    const newTheme = currentTheme === 'dark' ? 'light' : 'dark';

    document.documentElement.setAttribute('data-theme', newTheme);
    localStorage.setItem('theme', newTheme);
}

function switchTab(tabId) {
    // Update navigation buttons
    document.querySelectorAll('.nav-btn').forEach(btn => {
        btn.classList.remove('active');
    });
    document.getElementById(`nav-${tabId}`).classList.add('active');

    // Update views
    document.querySelectorAll('.view').forEach(view => {
        view.style.display = 'none';
        view.classList.remove('active');
    });

    const targetView = document.getElementById(`view-${tabId}`);
    targetView.style.display = 'block';
    // Small timeout to allow display:block to apply before adding opacity/transition classes if needed
    setTimeout(() => {
        targetView.classList.add('active');
    }, 10);
}

// Global state for calculations
let promoActive = false;
let currentTotal = 5.00; // Base fare

function calculateFare() {
    const packageType = document.getElementById('package-type').value;
    let base = 5.00;
    let surcharge = 0.00;

    switch(packageType) {
        case 'food':
            surcharge = 2.00;
            break;
        case 'groceries':
            surcharge = 4.00;
            break;
        case 'electronics':
            surcharge = 5.00;
            break;
        case 'custom':
            surcharge = 10.00;
            break;
        default: // documents
            surcharge = 0.00;
    }

    document.getElementById('base-fare').innerText = `$${base.toFixed(2)}`;
    document.getElementById('weight-surcharge').innerText = `$${surcharge.toFixed(2)}`;

    let total = base + surcharge;

    if (promoActive) {
        let discount = total * 0.20; // 20% discount
        document.getElementById('promo-discount').innerText = `-$${discount.toFixed(2)}`;
        total -= discount;
    }

    currentTotal = total;
    document.getElementById('total-fare').innerText = `$${total.toFixed(2)}`;
}

function applyPromo() {
    const code = document.getElementById('promo-code').value.trim().toUpperCase();
    if (code === 'SPEEDY20' || code === 'BADSHAH') {
        promoActive = true;
        document.getElementById('promo-row').style.display = 'flex';
        calculateFare(); // Recalculate with promo
        alert('Promo code applied successfully!');
    } else {
        alert('Invalid promo code. Try SPEEDY20.');
    }
}

// Global Order State
let currentOrderDetails = {};

function handleFormSubmit(e) {
    e.preventDefault();

    // Save order details for WhatsApp
    currentOrderDetails = {
        pickup: document.getElementById('pickup').value,
        delivery: document.getElementById('delivery').value,
        packageType: document.getElementById('package-type').value,
        instructions: document.getElementById('instructions').value,
        totalFare: currentTotal.toFixed(2)
    };

    // Hide form, show simulation
    document.getElementById('intake-form').parentElement.style.display = 'none';
    const simDiv = document.getElementById('rider-simulation');
    simDiv.style.display = 'block';

    simulateRiderMatching();
}

function simulateRiderMatching() {
    const logger = document.getElementById('progress-logger');
    const scanningState = document.getElementById('scanning-state');
    const matchedState = document.getElementById('matched-state');

    let logs = [
        "Connecting to dispatch server...",
        "Pinging nearby couriers...",
        "Analyzing 5 available riders...",
        "Match found! Confirming details..."
    ];

    let step = 0;
    logger.innerText = logs[step];

    const interval = setInterval(() => {
        step++;
        if (step < logs.length) {
            logger.innerText = logs[step];
        } else {
            clearInterval(interval);
            scanningState.style.display = 'none';
            matchedState.style.display = 'block';
        }
    }, 1200); // 1.2 seconds per step
}

function launchWhatsApp() {
    const phone = "1234567890"; // Placeholder dummy hotline number
    const text = `*New Speedy Badshah Order* 🚀\n\n` +
                 `*Pickup:* ${currentOrderDetails.pickup}\n` +
                 `*Delivery:* ${currentOrderDetails.delivery}\n` +
                 `*Package Type:* ${currentOrderDetails.packageType}\n` +
                 `*Total Fare:* $${currentOrderDetails.totalFare}\n` +
                 `*Notes:* ${currentOrderDetails.instructions || 'N/A'}`;

    const url = `https://wa.me/${phone}?text=${encodeURIComponent(text)}`;
    window.open(url, '_blank');
}

// Driver Onboarding Flow
function handleDragOver(e) {
    e.preventDefault();
    e.currentTarget.classList.add('dragover');
}

function handleDrop(e, docType) {
    e.preventDefault();
    e.currentTarget.classList.remove('dragover');

    if (e.dataTransfer.files && e.dataTransfer.files.length > 0) {
        const file = e.dataTransfer.files[0];
        displayFileName(file.name, docType);
    }
}

function handleFileSelect(e, docType) {
    if (e.target.files && e.target.files.length > 0) {
        const file = e.target.files[0];
        displayFileName(file.name, docType);
    }
}

function displayFileName(name, docType) {
    document.getElementById(`name-${docType}`).innerText = `✓ ${name}`;
}

function submitOnboarding() {
    const cnic = document.getElementById('name-cnic').innerText;
    const license = document.getElementById('name-license').innerText;

    if (cnic && license) {
        document.getElementById('onboarding-flow').style.display = 'none';
        document.getElementById('captain-dashboard').style.display = 'block';
    } else {
        alert("Please upload both CNIC and License documents to proceed.");
    }
}

// Captain Dashboard Logic
function toggleStatus() {
    const toggle = document.getElementById('status-toggle');
    const text = document.getElementById('status-text');

    if (toggle.checked) {
        text.innerText = 'ONLINE';
        text.style.color = 'var(--success)';
        document.querySelector('.job-board').style.opacity = '1';
        document.querySelector('.job-board').style.pointerEvents = 'auto';
    } else {
        text.innerText = 'OFFLINE';
        text.style.color = 'var(--text-secondary)';
        document.querySelector('.job-board').style.opacity = '0.5';
        document.querySelector('.job-board').style.pointerEvents = 'none';
    }
}

// Workflow Stepper Logic
const jobSteps = [
    "Claim Job",
    "Arrived at Pickup",
    "Package Picked Up",
    "Arrived at Dropoff",
    "Complete Delivery"
];

function advanceJob(jobId, currentStepIndex) {
    const stepperContainer = document.getElementById(`stepper-${jobId}`);

    let nextStepIndex = currentStepIndex + 1;

    if (nextStepIndex < jobSteps.length) {
        stepperContainer.innerHTML = `
            <button class="btn btn-step" style="background-color: #007bff; color: white;" onclick="advanceJob(${jobId}, ${nextStepIndex})">
                ${jobSteps[nextStepIndex]}
            </button>
        `;
    } else {
        // Job Complete
        stepperContainer.innerHTML = `
            <div style="text-align: center; color: var(--success); font-weight: bold; padding: 10px; background: rgba(40, 167, 69, 0.1); border-radius: 8px;">
                ✓ Delivery Completed
            </div>
        `;
        // Optionally update earnings here
        const earningsEl = document.querySelector('.stats-header p:nth-of-type(1)');
        const currentEarnings = parseFloat(earningsEl.innerText.replace('$', ''));
        earningsEl.innerText = `$${(currentEarnings + 15.00).toFixed(2)}`;

        const ordersEl = document.querySelector('.stats-header p:nth-of-type(2)');
        const currentOrders = parseInt(ordersEl.innerText);
        ordersEl.innerText = `${currentOrders + 1} Orders Completed`;
    }
}