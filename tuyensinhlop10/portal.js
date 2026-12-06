const menuButton = document.querySelector('.portal-menu-button');
const sidebar = document.querySelector('.portal-sidebar');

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
