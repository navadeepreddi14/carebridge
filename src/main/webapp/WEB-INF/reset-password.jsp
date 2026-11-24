
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Reset Password | CareBridge</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --primary: #1677e8;
            --primary-dark: #0756b3;
            --text: #17324d;
            --muted: #718096;
            --border: #dce7f2;
            --background: #f2f7fd;
            --success: #16845b;
            --error: #c0392b;
        }

        body {
            min-height: 100vh;
            font-family: Arial, Helvetica, sans-serif;
            background: var(--background);
            color: var(--text);
            display: flex;
            flex-direction: column;
        }

        /* NAVBAR */

        .navbar {
            min-height: 76px;
            padding: 15px 7%;
            background: #ffffff;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 1px solid #e5edf6;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
            color: var(--text);
        }

        .brand-icon {
            width: 44px;
            height: 44px;
            border-radius: 13px;
            background: var(--primary);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 29px;
            font-weight: bold;
        }

        .brand-name {
            font-size: 23px;
            font-weight: 800;
        }

        .brand-name span {
            color: var(--primary);
        }

        .nav-link {
            color: var(--primary-dark);
            text-decoration: none;
            font-size: 14px;
            font-weight: 700;
        }

        .nav-link:hover {
            text-decoration: underline;
        }

        /* MAIN */

        .main-container {
            flex: 1;
            width: 100%;
            max-width: 1150px;
            margin: auto;
            padding: 45px 25px;
            display: grid;
            grid-template-columns: 1fr 0.9fr;
            gap: 65px;
            align-items: center;
        }

        /* LEFT PANEL */

        .hero {
            padding: 20px 0;
        }

        .eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            padding: 10px 15px;
            border-radius: 30px;
            background: #e1efff;
            color: var(--primary-dark);
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 0.7px;
            margin-bottom: 25px;
        }

        .status-dot {
            width: 8px;
            height: 8px;
            background: #20a875;
            border-radius: 50%;
        }

        .hero h1 {
            font-size: clamp(35px, 4vw, 51px);
            line-height: 1.2;
            letter-spacing: -1.5px;
            margin-bottom: 20px;
        }

        .hero h1 span {
            color: var(--primary);
        }

        .hero-description {
            max-width: 470px;
            font-size: 15px;
            line-height: 1.9;
            color: var(--muted);
        }

        .benefits {
            display: flex;
            flex-direction: column;
            gap: 18px;
            margin-top: 32px;
        }

        .benefit {
            display: flex;
            align-items: center;
            gap: 13px;
            color: #42566c;
            font-size: 14px;
        }

        .benefit-icon {
            width: 39px;
            height: 39px;
            flex-shrink: 0;
            border-radius: 11px;
            background: white;
            border: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
            font-size: 18px;
        }

        /* RESET CARD */

        .reset-card {
            background: white;
            border: 1px solid #e2eaf4;
            border-radius: 24px;
            padding: 38px;
            box-shadow: 0 18px 55px rgba(30, 76, 125, 0.09);
        }

        .card-icon {
            width: 65px;
            height: 65px;
            border-radius: 18px;
            background: #e8f2ff;
            color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 31px;
            margin-bottom: 24px;
        }

        .reset-card h2 {
            font-size: 27px;
            letter-spacing: -0.6px;
            margin-bottom: 12px;
        }

        .card-description {
            color: var(--muted);
            font-size: 14px;
            line-height: 1.8;
            margin-bottom: 27px;
        }

        .form-group {
            margin-bottom: 21px;
        }

        .form-group label {
            display: block;
            margin-bottom: 10px;
            font-size: 13px;
            font-weight: 700;
        }

        .input-wrapper {
            position: relative;
        }

        .form-group input {
            width: 100%;
            height: 52px;
            padding: 0 48px 0 15px;
            border: 1px solid var(--border);
            border-radius: 11px;
            outline: none;
            background: #fbfdff;
            color: var(--text);
            font-size: 14px;
            transition: border-color 0.2s, box-shadow 0.2s;
        }

        .form-group input:focus {
            border-color: var(--primary);
            background: white;
            box-shadow: 0 0 0 4px rgba(22, 119, 232, 0.10);
        }

        .form-group input::placeholder {
            color: #a0adbb;
        }

        .toggle-password {
            position: absolute;
            top: 50%;
            right: 13px;
            transform: translateY(-50%);
            border: none;
            background: transparent;
            color: var(--primary-dark);
            cursor: pointer;
            font-size: 12px;
            font-weight: 700;
            padding: 6px;
        }

        .password-hint {
            margin-top: 8px;
            font-size: 12px;
            color: var(--muted);
            line-height: 1.6;
        }

        .password-status {
            min-height: 18px;
            margin-top: 7px;
            font-size: 12px;
        }

        .password-status.success {
            color: var(--success);
        }

        .password-status.error {
            color: var(--error);
        }

        .submit-button {
            width: 100%;
            min-height: 53px;
            margin-top: 5px;
            border: none;
            border-radius: 11px;
            background: var(--primary);
            color: white;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s, transform 0.2s;
        }

        .submit-button:hover {
            background: var(--primary-dark);
            transform: translateY(-1px);
        }

        .submit-button:disabled {
            opacity: 0.65;
            cursor: not-allowed;
            transform: none;
        }

        .security-note {
            display: flex;
            gap: 10px;
            padding: 14px;
            margin-top: 22px;
            background: #f3f8ff;
            border-radius: 10px;
            color: #62758b;
            font-size: 12px;
            line-height: 1.7;
        }

        .security-note span {
            color: var(--primary);
            font-size: 17px;
        }

        .back-link {
            display: block;
            margin-top: 23px;
            text-align: center;
            color: #53677d;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
        }

        .back-link:hover {
            color: var(--primary);
        }

        /* FOOTER */

        .footer {
            padding: 22px 15px;
            background: white;
            border-top: 1px solid #e5edf6;
            text-align: center;
            font-size: 12px;
            color: #8190a1;
        }

        .footer strong {
            color: var(--primary-dark);
        }

        @media (max-width: 850px) {
            .main-container {
                grid-template-columns: 1fr;
                max-width: 540px;
                gap: 25px;
                padding: 30px 20px;
            }

            .hero {
                text-align: center;
            }

            .hero-description {
                margin: auto;
            }

            .benefits {
                align-items: flex-start;
                width: fit-content;
                margin: 25px auto 0;
                text-align: left;
            }

            .hero h1 {
                font-size: 38px;
            }
        }

        @media (max-width: 480px) {
            .navbar {
                min-height: 68px;
                padding: 12px 18px;
            }

            .brand-icon {
                width: 38px;
                height: 38px;
                font-size: 25px;
            }

            .brand-name {
                font-size: 20px;
            }

            .nav-link {
                font-size: 12px;
            }

            .main-container {
                padding: 25px 15px;
            }

            .hero h1 {
                font-size: 32px;
            }

            .reset-card {
                padding: 27px 21px;
                border-radius: 19px;
            }

            .reset-card h2 {
                font-size: 24px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            *,
            *::before,
            *::after {
                transition: none !important;
            }
        }
    </style>
</head>

<body>

    <!-- NAVBAR -->

    <header class="navbar">
        <a href="index.html" class="brand">
            <div class="brand-icon" aria-hidden="true">+</div>
            <div class="brand-name">Care<span>Bridge</span></div>
        </a>

        <a href="login.html" class="nav-link">
            Back to Login &rarr;
        </a>
    </header>


    <!-- MAIN CONTENT -->

    <main class="main-container">

        <!-- LEFT INFORMATION -->

        <section class="hero">

            <div class="eyebrow">
                <span class="status-dot"></span>
                SECURE ACCOUNT RECOVERY
            </div>

            <h1>
                A fresh start for<br>
                your <span>account.</span>
            </h1>

            <p class="hero-description">
                Create a new password to regain access to your
                CareBridge account and continue managing your
                appointments and healthcare journey.
            </p>

            <div class="benefits">

                <div class="benefit">
                    <div class="benefit-icon" aria-hidden="true">
                        &#128274;
                    </div>
                    <span>Protect your account with a new password</span>
                </div>

                <div class="benefit">
                    <div class="benefit-icon" aria-hidden="true">
                        &#10003;
                    </div>
                    <span>Your reset link can only be used once</span>
                </div>

                <div class="benefit">
                    <div class="benefit-icon" aria-hidden="true">
                        &#128737;
                    </div>
                    <span>Reset links expire after 15 minutes</span>
                </div>

            </div>
        </section>


        <!-- RESET PASSWORD FORM -->

        <section class="reset-card" aria-labelledby="reset-title">

            <div class="card-icon" aria-hidden="true">
                &#128273;
            </div>

            <h2 id="reset-title">Reset password</h2>

            <p class="card-description">
                Enter your new password below and confirm it
                to complete your account recovery.
            </p>

            <!--
                Preserve existing servlet mapping:
                POST /reset-password

                Preserve parameter names:
                token, newPassword, confirmPassword
            -->

            <form id="resetForm"
                  action="${pageContext.request.contextPath}/reset-password"
                  method="post">

                <input type="hidden"
                       name="token"
                       value="<%= org.apache.commons.text.StringEscapeUtils.escapeHtml4(
                           String.valueOf(request.getAttribute("token") == null
                               ? "" : request.getAttribute("token"))) %>">

                <div class="form-group">
                    <label for="newPassword">New password</label>

                    <div class="input-wrapper">
                        <input
                            type="password"
                            id="newPassword"
                            name="newPassword"
                            placeholder="Enter new password"
                            minlength="8"
                            maxlength="72"
                            autocomplete="new-password"
                            required>

                        <button type="button"
                                class="toggle-password"
                                data-target="newPassword"
                                aria-label="Show new password">
                            Show
                        </button>
                    </div>

                    <p class="password-hint">
                        Use at least 8 characters.
                    </p>
                </div>

                <div class="form-group">
                    <label for="confirmPassword">Confirm password</label>

                    <div class="input-wrapper">
                        <input
                            type="password"
                            id="confirmPassword"
                            name="confirmPassword"
                            placeholder="Re-enter new password"
                            minlength="8"
                            maxlength="72"
                            autocomplete="new-password"
                            required>

                        <button type="button"
                                class="toggle-password"
                                data-target="confirmPassword"
                                aria-label="Show confirm password">
                            Show
                        </button>
                    </div>

                    <p id="passwordStatus"
                       class="password-status"
                       aria-live="polite"></p>
                </div>

                <button type="submit" class="submit-button">
                    Update Password &rarr;
                </button>

            </form>

            <div class="security-note">
                <span aria-hidden="true">&#128274;</span>
                <div>
                    Never share your password or reset link
                    with anyone. If you did not request this
                    change, you can leave this page.
                </div>
            </div>

            <a href="login.html" class="back-link">
                &larr; Return to Login
            </a>

        </section>

    </main>


    <!-- FOOTER -->

    <footer class="footer">
        &copy; 2026 <strong>CareBridge</strong>.
        Your health journey, connected with care.
    </footer>


    <!-- FORM VALIDATION AND PASSWORD VISIBILITY -->

    <script>
        const resetForm = document.getElementById("resetForm");
        const newPassword = document.getElementById("newPassword");
        const confirmPassword = document.getElementById("confirmPassword");
        const passwordStatus = document.getElementById("passwordStatus");

        // Show / hide password
        document.querySelectorAll(".toggle-password").forEach(function(button) {
            button.addEventListener("click", function() {
                const input = document.getElementById(
                    this.getAttribute("data-target")
                );

                const showPassword = input.type === "password";

                input.type = showPassword ? "text" : "password";
                this.textContent = showPassword ? "Hide" : "Show";

                this.setAttribute(
                    "aria-label",
                    showPassword ? "Hide password" : "Show password"
                );
            });
        });

        // Check password confirmation
        function checkPasswords() {
            if (!confirmPassword.value) {
                passwordStatus.textContent = "";
                passwordStatus.className = "password-status";
                confirmPassword.setCustomValidity("");
                return true;
            }

            if (newPassword.value !== confirmPassword.value) {
                passwordStatus.textContent = "Passwords do not match.";
                passwordStatus.className = "password-status error";
                confirmPassword.setCustomValidity(
                    "The passwords do not match."
                );
                return false;
            }

            passwordStatus.textContent = "Passwords match.";
            passwordStatus.className = "password-status success";
            confirmPassword.setCustomValidity("");
            return true;
        }

        newPassword.addEventListener("input", checkPasswords);
        confirmPassword.addEventListener("input", checkPasswords);

        resetForm.addEventListener("submit", function(event) {
            if (!checkPasswords()) {
                event.preventDefault();
                confirmPassword.reportValidity();
                return;
            }

            if (newPassword.value.length < 8) {
                event.preventDefault();
                newPassword.setCustomValidity(
                    "Password must contain at least 8 characters."
                );
                newPassword.reportValidity();
                newPassword.setCustomValidity("");
            }
        });
    </script>

</body>
</html>
