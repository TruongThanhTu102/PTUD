const menuButton = document.querySelector('.portal-menu-button');
const sidebar = document.querySelector('.portal-sidebar');

let validationField;
let validationBubble;
let pendingInvalidField;

function closeValidationBubble() {
    if (!validationBubble) return;
    const descriptions = (validationField.getAttribute('aria-describedby') || '').split(/\s+/)
        .filter(id => id && id !== validationBubble.id);
    if (descriptions.length) {
        validationField.setAttribute('aria-describedby', descriptions.join(' '));
    } else {
        validationField.removeAttribute('aria-describedby');
    }
    validationBubble.remove();
    validationBubble = null;
    validationField = null;
}

function positionValidationBubble() {
    if (!validationBubble) return;
    const field = validationField.getBoundingClientRect();
    const viewportWidth = document.documentElement.clientWidth;
    const viewportHeight = document.documentElement.clientHeight;
    if (!validationField.isConnected || !validationField.getClientRects().length ||
        field.bottom <= 0 || field.top >= viewportHeight) {
        closeValidationBubble();
        return;
    }
    const center = field.left + field.width / 2;
    const width = validationBubble.offsetWidth;
    const height = validationBubble.offsetHeight;
    const left = Math.max(12, Math.min(center - width / 2, viewportWidth - width - 12));
    const below = field.top < height + 22;
    validationBubble.style.left = left + 'px';
    validationBubble.style.top = (below ? field.bottom + 10 : field.top - height - 10) + 'px';
    validationBubble.style.setProperty('--bubble-arrow', Math.max(12, Math.min(center - left, width - 12)) + 'px');
    validationBubble.classList.toggle('is-below', below);
}

document.addEventListener('invalid', event => {
    const field = event.target;
    if (!field.getClientRects().length) return;
    event.preventDefault();
    if (pendingInvalidField) return;
    pendingInvalidField = field;

    setTimeout(() => {
        pendingInvalidField = null;
        if (!field.isConnected || field.validity.valid) return;
        closeValidationBubble();
        validationField = field;
        validationBubble = document.createElement('span');
        validationBubble.id = 'portal-validation-message';
        validationBubble.className = 'validation-bubble';
        validationBubble.setAttribute('role', 'alert');
        const container = field.closest('dialog') || document.body;
        container.append(validationBubble);
        validationBubble.textContent = field.validationMessage;
        const description = field.getAttribute('aria-describedby');
        field.setAttribute('aria-describedby', [description, validationBubble.id].filter(Boolean).join(' '));
        field.focus();
        positionValidationBubble();
    }, 0);
}, true);

for (const eventName of ['input', 'change', 'focusout', 'reset']) {
    document.addEventListener(eventName, event => {
        if (event.target === validationField || event.type === 'reset' && event.target === validationField?.form) {
            closeValidationBubble();
        }
    });
}
document.addEventListener('keydown', event => {
    if (event.key === 'Escape') closeValidationBubble();
});
window.addEventListener('resize', positionValidationBubble);
window.addEventListener('scroll', positionValidationBubble, { capture: true, passive: true });

if (menuButton && sidebar) {
    document.documentElement.classList.add('has-menu-script');
    const setMenu = (open) => {
        menuButton.setAttribute('aria-expanded', String(open));
        sidebar.classList.toggle('is-open', open);
    };

    menuButton.addEventListener('click', () => setMenu(menuButton.getAttribute('aria-expanded') !== 'true'));
    document.addEventListener('keydown', (event) => {
        if (event.key === 'Escape' && menuButton.getAttribute('aria-expanded') === 'true') {
            setMenu(false);
            menuButton.focus();
        }
    });
}

const passwordToggle = document.querySelector('[data-password-toggle]');
if (passwordToggle) {
    const input = document.getElementById(passwordToggle.getAttribute('aria-controls'));
    const openEye = passwordToggle.querySelector('[data-eye-open]');
    const closedEye = passwordToggle.querySelector('[data-eye-closed]');
    passwordToggle.hidden = false;
    passwordToggle.addEventListener('click', () => {
        const show = input.type === 'password';
        input.type = show ? 'text' : 'password';
        openEye.toggleAttribute('hidden', show);
        closedEye.toggleAttribute('hidden', !show);
        passwordToggle.setAttribute('aria-label', show ? 'Ẩn mật khẩu' : 'Hiện mật khẩu');
    });
}

const gradingAssignment = document.querySelector('[data-grading-assignment]');
if (gradingAssignment) {
    const teacher = gradingAssignment.querySelector('select[name="staff"]');
    const fixedTeacher = gradingAssignment.querySelector('input[name="staff"]');
    const subject = gradingAssignment.elements.subject;
    const placeholder = subject.options[0];
    const syncSubjects = () => {
        const major = teacher?.selectedOptions[0]?.dataset.major || fixedTeacher?.dataset.major || '';
        let hasSubject = false;
        for (const option of subject.options) {
            if (!option.value) continue;
            const allowed = major !== '' && option.dataset.major === major;
            option.hidden = !allowed;
            option.disabled = !allowed;
            hasSubject ||= allowed;
            if (!allowed && option.selected) subject.value = '';
        }
        const staffName = gradingAssignment.dataset.staffLabel.toLowerCase();
        const subjectName = gradingAssignment.dataset.subjectLabel.toLowerCase();
        placeholder.textContent = !(teacher?.value || fixedTeacher?.value) ? 'Chọn ' + staffName + ' trước' :
            hasSubject ? 'Chọn ' + subjectName : 'Chưa có môn phù hợp';
    };
    teacher?.addEventListener('change', syncSubjects);
    syncSubjects();
}

for (const dialog of document.querySelectorAll('.portal-dialog')) {
    if (typeof dialog.showModal !== 'function') continue;
    const close = dialog.querySelector('[data-close-dialog]');
    if (dialog.hasAttribute('data-open-on-load')) {
        dialog.removeAttribute('open');
        dialog.showModal();
        dialog.addEventListener('cancel', event => {
            event.preventDefault();
            close.click();
        });
    } else {
        let opener;
        for (const trigger of document.querySelectorAll('[data-open-dialog="' + dialog.id + '"]')) {
            trigger.addEventListener('click', event => {
                if (trigger.tagName === 'A' && (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey)) return;
                event.preventDefault();
                opener = trigger;
                dialog.showModal();
            });
        }
        close.addEventListener('click', event => {
            event.preventDefault();
            dialog.close();
        });
        dialog.addEventListener('close', () => opener?.focus());
    }
}

for (const select of document.querySelectorAll('[data-nhapdiem-filter]')) {
    select.addEventListener('change', () => select.form.requestSubmit());
}

const schoolForm = document.querySelector('[data-school-form]');
const schoolCapacity = schoolForm?.querySelector('[data-school-capacity]');
if (schoolCapacity) {
    const { type, status, capacity } = schoolForm.elements;
    const syncCapacity = () => {
        const show = type.value === 'THPT' && status.value === 'Hoạt động';
        schoolCapacity.hidden = !show;
        capacity.disabled = !show;
    };
    type.addEventListener('change', syncCapacity);
    status.addEventListener('change', syncCapacity);
    syncCapacity();
}

for (const form of document.querySelectorAll('[data-phuckhao-phancong]')) {
    const first = form.elements.pc1;
    const second = form.elements.pc2;
    const confirmAssignment = form.elements.assign;
    const validateGraders = () => {
        confirmAssignment.disabled = !first.value || !second.value;
        const firstGrader = first.selectedOptions[0]?.dataset.nhanSu;
        const secondGrader = second.selectedOptions[0]?.dataset.nhanSu;
        second.setCustomValidity(firstGrader && firstGrader === secondGrader
            ? 'Phải chọn 02 người chấm khác nhau.'
            : '');
    };
    first.addEventListener('change', validateGraders);
    second.addEventListener('change', validateGraders);
    validateGraders();
}
