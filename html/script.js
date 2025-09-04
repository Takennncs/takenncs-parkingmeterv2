// script.js - takenncs
document.addEventListener('DOMContentLoaded', () => {
    const payButton = document.getElementById('pay-button');
    const checkButton = document.getElementById('check-button');
    const cancelButton = document.getElementById('cancel-button');
    const statusDiv = document.getElementById('status');
    const meterDiv = document.getElementById('parking-meter');

    window.addEventListener('message', (event) => {
        const data = event.data;
        if (data.type === 'openUI') {
            meterDiv.style.display = 'block';
            statusDiv.textContent = 'Ühtegi toimingut pole tehtud:';

            statusDiv.style.color = '#fff';
            payButton.textContent = `Maksa parkimise eest ${data.amount}$`;
            checkButton.classList.toggle('hidden', !data.isPolice);
        } else if (data.type === 'closeUI') {
            meterDiv.style.display = 'none';
        } else if (data.type === 'updateStatus') {
            statusDiv.textContent = data.message;
            statusDiv.style.color = data.success ? 'lime' : 'red';
        }
    });

    function sendMessage(type, data={}) {
        fetch(`https://${GetParentResourceName()}/${type}`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(data)
        });
    }

    payButton.addEventListener('click', () => sendMessage('payParking'));
    checkButton.addEventListener('click', () => sendMessage('checkParking'));
    cancelButton.addEventListener('click', () => sendMessage('closeUI'));

    document.addEventListener('keydown', (e) => {
        if (e.key === "Escape") cancelButton.click();
    });
});
