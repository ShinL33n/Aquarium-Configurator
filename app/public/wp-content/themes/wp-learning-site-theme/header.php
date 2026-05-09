<!DOCTYPE html>
<html <?php language_attributes(); ?>>
    <header>
        <meta charset="<?php bloginfo('charset'); ?>">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <?php wp_head(); ?>
    </header>
    

    <body <?php body_class(); ?>>

    <div class="flow-grid" style="min-height: 100vh">

        <nav class="nav full-width flow-grid bg-primary section-line">
            <div class="nav-header container-flex-row">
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

                <div class="nav-header__hamburger">
                    <div class="hamburger__icon container-flex-column gap-s">
                        <input type="checkbox" class="hamburger__switch">
                        <span id="ham-line-1" class="hamburger__line"></span>
                        <span id="ham-line-2" class="hamburger__line"></span>
                        <span id="ham-line-3" class="hamburger__line"></span>
                    </div>
                </div>

                <div class="nav-header__backdrop"></div>

                <div class="nav-header__menu container-flex-row gap-xl">
                    <?php wp_nav_menu(array(
                        'theme_location' => 'headerMenuLocation'
                    )); ?>
                </div>
            </div>

            <script>
                document.querySelectorAll('.nav-header .menu-item-has-children').forEach(function(li) {
                    li.addEventListener('click', function(event) {
                        if (event.target === li || event.target.matches('li::after')) {
                            li.classList.toggle('open');
                        }
                    });
                });
            </script>

        </nav>
        

        <main class="full-width flow-grid">