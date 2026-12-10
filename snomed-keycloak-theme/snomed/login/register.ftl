<#-- Copy of the base register.ftl (Keycloak 26.5.3) with an intro line added under the title
     a "?" password requirements hint next to the Password label, and terms and conditions
     shown in a pop-up instead of inline.
     Re-diff against the base theme when upgrading Keycloak. -->
<#import "template.ftl" as layout>
<#import "user-profile-commons.ftl" as userProfileCommons>
<#import "register-commons.ftl" as registerCommons>
<@layout.registrationLayout displayMessage=messagesPerField.exists('global') displayRequiredFields=true; section>
    <#if section = "header">
        <#if messageHeader??>
            ${kcSanitize(msg("${messageHeader}"))?no_esc}
        <#else>
            ${msg("registerTitle")}
        </#if>
    <#elseif section = "form">
        <p id="kc-register-intro" class="si-register-intro">${msg("registerIntro")}</p>
        <form id="kc-register-form" class="${properties.kcFormClass!}" action="${url.registrationAction}" method="post">

            <@userProfileCommons.userProfileFormFields; callback, attribute>
                <#if callback = "afterField">
                <#-- render password fields just under the username or email (if used as username) -->
                    <#if passwordRequired?? && (attribute.name == 'username' || (attribute.name == 'email' && realm.registrationEmailAsUsername))>
                        <div class="${properties.kcFormGroupClass!}">
                            <div class="${properties.kcLabelWrapperClass!}">
                                <label for="password" class="${properties.kcLabelClass!}">${msg("password")}</label> *
                                <div class="si-pw-help">
                                    <button type="button" class="si-pw-help-btn" aria-label="${msg("passwordHintButton")}"
                                            aria-describedby="si-pw-hint">?</button>
                                    <div id="si-pw-hint" class="si-pw-hint" role="tooltip">
                                        <span class="si-pw-hint-title">${msg("passwordHintTitle")}</span>
                                        <ul>
                                            <li>${msg("passwordHintLength")}</li>
                                            <li>${msg("passwordHintCase")}</li>
                                            <li>${msg("passwordHintNumber")}</li>
                                            <li>${msg("passwordHintSpecial")}</li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <div class="${properties.kcInputWrapperClass!}">
                                <div class="${properties.kcInputGroup!}" dir="ltr">
                                    <input type="password" id="password" class="${properties.kcInputClass!}" name="password"
                                           autocomplete="new-password"
                                           aria-invalid="<#if messagesPerField.existsError('password','password-confirm')>true</#if>"
                                           aria-describedby="si-pw-hint"
                                    />
                                    <button class="${properties.kcFormPasswordVisibilityButtonClass!}" type="button" aria-label="${msg('showPassword')}"
                                            aria-controls="password"  data-password-toggle
                                            data-icon-show="${properties.kcFormPasswordVisibilityIconShow!}" data-icon-hide="${properties.kcFormPasswordVisibilityIconHide!}"
                                            data-label-show="${msg('showPassword')}" data-label-hide="${msg('hidePassword')}">
                                        <i class="${properties.kcFormPasswordVisibilityIconShow!}" aria-hidden="true"></i>
                                    </button>
                                </div>

                                <#if messagesPerField.existsError('password')>
                                    <span id="input-error-password" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
		                                ${kcSanitize(messagesPerField.get('password'))?no_esc}
		                            </span>
                                </#if>
                            </div>
                        </div>

                        <div class="${properties.kcFormGroupClass!}">
                            <div class="${properties.kcLabelWrapperClass!}">
                                <label for="password-confirm"
                                       class="${properties.kcLabelClass!}">${msg("passwordConfirm")}</label> *
                            </div>
                            <div class="${properties.kcInputWrapperClass!}">
                                <div class="${properties.kcInputGroup!}" dir="ltr">
                                    <input type="password" id="password-confirm" class="${properties.kcInputClass!}"
                                           name="password-confirm" autocomplete="new-password"
                                           aria-invalid="<#if messagesPerField.existsError('password-confirm')>true</#if>"
                                    />
                                    <button class="${properties.kcFormPasswordVisibilityButtonClass!}" type="button" aria-label="${msg('showPassword')}"
                                            aria-controls="password-confirm"  data-password-toggle
                                            data-icon-show="${properties.kcFormPasswordVisibilityIconShow!}" data-icon-hide="${properties.kcFormPasswordVisibilityIconHide!}"
                                            data-label-show="${msg('showPassword')}" data-label-hide="${msg('hidePassword')}">
                                        <i class="${properties.kcFormPasswordVisibilityIconShow!}" aria-hidden="true"></i>
                                    </button>
                                </div>

                                <#if messagesPerField.existsError('password-confirm')>
                                    <span id="input-error-password-confirm" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
		                                ${kcSanitize(messagesPerField.get('password-confirm'))?no_esc}
		                            </span>
                                </#if>
                            </div>
                        </div>
                    </#if>
                </#if>
            </@userProfileCommons.userProfileFormFields>

            <#-- Terms and conditions: replaces <@registerCommons.termsAcceptance/>, which prints the
                 full termsText inline. Here the checkbox label links to a pop-up (<dialog>) holding
                 the same termsText. Shown only when the "Terms and conditions" step
                 (registration-terms-and-conditions) is in the registration flow; that step rejects
                 the submission unless termsAccepted is ticked, so the account is not created. -->
            <#if termsAcceptanceRequired??>
                <div class="${properties.kcFormGroupClass!} si-terms">
                    <div class="${properties.kcLabelWrapperClass!} si-terms-row">
                        <input type="checkbox" id="termsAccepted" name="termsAccepted" class="${properties.kcCheckboxInputClass!}"
                               aria-invalid="<#if messagesPerField.existsError('termsAccepted')>true</#if>"
                        />
                        <label for="termsAccepted" class="${properties.kcLabelClass!}">${msg("siTermsAgree")}</label>
                        <button type="button" class="si-terms-link" aria-haspopup="dialog" aria-controls="si-terms-dialog">${msg("termsTitle")}</button>
                    </div>
                    <#if messagesPerField.existsError('termsAccepted')>
                        <div class="${properties.kcLabelWrapperClass!}">
                            <span id="input-error-terms-accepted" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                ${kcSanitize(messagesPerField.get('termsAccepted'))?no_esc}
                            </span>
                        </div>
                    </#if>
                    <dialog id="si-terms-dialog" class="si-terms-dialog" aria-labelledby="si-terms-dialog-title">
                        <h2 id="si-terms-dialog-title" class="si-terms-dialog-title">${msg("termsTitle")}</h2>
                        <div class="si-terms-dialog-body">
                            ${kcSanitize(msg("termsText"))?no_esc}
                        </div>
                        <div class="si-terms-dialog-actions">
                            <button type="button" class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!}" data-si-terms-accept>${msg("doAccept")}</button>
                            <button type="button" class="${properties.kcButtonClass!} ${properties.kcButtonDefaultClass!} si-terms-close" data-si-terms-close>${msg("siTermsClose")}</button>
                        </div>
                    </dialog>
                </div>
                <script>
                    (function () {
                        var dialog = document.getElementById("si-terms-dialog");
                        var opener = document.querySelector(".si-terms-link");
                        var box = document.getElementById("termsAccepted");
                        if (!dialog || !opener || typeof dialog.showModal !== "function") { return; }
                        opener.addEventListener("click", function () { dialog.showModal(); });
                        dialog.querySelector("[data-si-terms-close]").addEventListener("click", function () { dialog.close(); });
                        dialog.querySelector("[data-si-terms-accept]").addEventListener("click", function () {
                            box.checked = true;
                            dialog.close();
                        });
                        // Click on the dimmed backdrop closes the pop-up (Esc also closes it natively).
                        dialog.addEventListener("click", function (e) { if (e.target === dialog) { dialog.close(); } });
                        dialog.addEventListener("close", function () { opener.focus(); });
                    })();
                </script>
            </#if>

            <#if recaptchaRequired?? && (recaptchaVisible!false)>
                <div class="form-group">
                    <div class="${properties.kcInputWrapperClass!}">
                        <div class="g-recaptcha" data-size="compact" data-sitekey="${recaptchaSiteKey}" data-action="${recaptchaAction}"></div>
                    </div>
                </div>
            </#if>

            <div class="${properties.kcFormGroupClass!}">
                <div id="kc-form-options" class="${properties.kcFormOptionsClass!}">
                    <div class="${properties.kcFormOptionsWrapperClass!}">
                        <span><a href="${url.loginUrl}">${msg("backToLogin")}</a></span>
                    </div>
                </div>

                <#if recaptchaRequired?? && !(recaptchaVisible!false)>
                    <script>
                        function onSubmitRecaptcha(token) {
                            document.getElementById("kc-register-form").requestSubmit();
                        }
                    </script>
                    <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                        <button class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} g-recaptcha" 
                            data-sitekey="${recaptchaSiteKey}" data-callback='onSubmitRecaptcha' data-action='${recaptchaAction}' type="submit">
                            ${msg("doRegister")}
                        </button>
                    </div>
                <#else>
                    <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                        <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}" type="submit" value="${msg("doRegister")}"/>
                    </div>
                </#if>
            </div>
        </form>
        <script type="module" src="${url.resourcesPath}/js/passwordVisibility.js"></script>
    </#if>
</@layout.registrationLayout>
