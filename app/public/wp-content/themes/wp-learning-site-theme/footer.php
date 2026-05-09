</main>
<footer class="footer container-flex-row align-flex-start gap-m">
    <div class="container-flex-column align-flex-start gap-l">
        <a class="brand-logo container-flex-row gap-xs" href="<?php echo site_url('/')?>" title="© {Brand} Logo">
            <svg class="brand-logo__img" width="32" height="32" viewBox="0 0 128 128" fill="none" alt="Qcube Logo" xmlns="http://www.w3.org/2000/svg">
                <path d="M64 0L128 26L64 52L0 26L64 0Z" fill="#ABE1ED"/>
                <path d="M128 31V101.963L66 128L66 57.0368L128 31Z" fill="#61FFE7"/>
                <path d="M128 31V101.963L66 128L66 57.0368L128 31Z" fill="#61FFE7"/>
                <path d="M0 31V101.963L61 128L61 57.0368L0 31Z" fill="#76CCE0"/>
                <path d="M0 31V101.963L61 128L61 57.0368L0 31Z" fill="#76CCE0"/>
            </svg>
            <div class="brand-logo__text">
                <p><b>L</b>ogo</p>
            </div>
        </a>
        <div class="contact-information">
            <h3>kontakt</h3>
            <div class="container-flex-row flex-start gap-s">
                <span class="dashicons dashicons-phone"></span>
                <p> +48 123 456 789 </p>
            </div>
            <div class="container-flex-row flex-start gap-s">
                <span class="dashicons dashicons-email"></span>
                <p>sample-mail@sample.net</p>
            </div>
            <div class="container-flex-row flex-start gap-s">
                <span class="dashicons dashicons-building"></span>
                <p>ul. Abcdef 1a, Gdańsk XX-XXX</p>
            </div>
        </div>
    </div>
        <div class="footer-menu container-flex-column align-flex-start">
            <h3>strony</h3>
            <?php 
            wp_nav_menu(array(
                'theme_location' => 'pagesFooterMenuLocation',
                'before' => '&rarrc; '
            ));
            ?>
        </div>

        <div class="footer-menu container-flex-column align-flex-start">
            <h3>linki</h3>
            <?php
            wp_nav_menu(array(
                'theme_location' => 'linksFooterMenuLocation',
                'before' => '&rarrc; '
            ));
            ?>
        </div>

        <div class="footer-menu container-flex-column align-flex-start">
            <h3>polityka strony</h3>
            <?php
            wp_nav_menu(array(
                'theme_location' => 'policyFooterMenuLocation',
                'before' => '&rarrc; '
            ));
            ?>
        </div>
</footer>
