<?php
    get_header(); ?>

        <div class="hierarchy-navigation">
            <a href="<?php echo get_post_type_archive_link('offer'); ?>">Oferty</a>
            <a href="<?php echo get_permalink()?>"><?php the_field('offer_title'); ?></a>
        </div>

        <?php
        while(have_posts()){
            the_post(); 
            $image = get_field('tank_image'); ?>

            <div class="page-heading full-width flow-grid" style="background-image: url(<?php echo get_theme_file_uri('/imgs/background-page-fish-10.jpg')?>)">
                <h1 class="title"><?php the_field('offer_title');?></h1>
                <p class="sub-heading">szczegóły oferty</p>
            </div>

            <div id="offer-grid" class="generic-content align-text-left">
                <div class="offer-img">
                    <?php 
                    if ($image) echo '<img src="' . esc_url($image['url']) . '" alt="' . esc_attr($image['alt']) . '" />';
                    else        echo '<img src="' . get_theme_file_uri('/imgs/Fish_Tank_Default_Img.png') . '" />';
                    ?>
                </div>

                <div class="offer-description">
                    <p class="sub-heading"><?php the_field('offer_title'); ?></p>
                    <p class="small"><?php the_time('F j Y\r. \o G:i');?></p>
                    <p class="color-text-secondary"><?php the_field('offer_content'); ?></p>
                </div>

                <div class="offer-capacity">
                    <div class="details__icon container-flex-column bg-secondary">
                        <?php the_field('capacity'); ?>l
                    </div>
                </div>

                <div class="offer-dimensions container-flex-column align-flex-start">
                    <div class="dimension">
                        <svg class="dimension__icon" width="49" height="22" viewBox="0 0 49 22" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <rect x="13" y="7" width="23" height="8" fill="currentColor"/>
                            <path d="M49 11L32.5 20.5263V1.47372L49 11Z" fill="currentColor"/>
                            <path d="M0 11L16.5 1.47372V20.5263L0 11Z" fill="currentColor"/>
                        </svg>
                        <span class="dimension__text">
                            Długość:
                        </span>
                        <span class="dimension__value">
                            <?php the_field('length'); ?>
                        </span>
                    </div>
                    <div class="dimension">
                        <svg class="dimension__icon" width="51" height="51" viewBox="0 0 51 51" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <rect x="14.1421" y="30.4055" width="23" height="8" transform="rotate(-45 14.1421 30.4055)" fill="currentColor"/>
                            <path d="M42.4264 7.77817L37.4952 26.1815L24.023 12.7093L42.4264 7.77817Z" fill="currentColor"/>
                            <path d="M7.77822 42.4264L12.7094 24.0231L26.1816 37.4953L7.77822 42.4264Z" fill="currentColor"/>
                        </svg>
                        <span class="dimension__text">
                            Szerokość:
                        </span>
                        <span class="dimension__value">
                            <?php the_field('width'); ?>
                        </span>
                    </div>
                    <div class="dimension">
                        <svg class="dimension__icon" width="22" height="49" viewBox="0 0 22 49" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <rect x="7" y="36" width="23" height="8" transform="rotate(-90 7 36)" fill="currentColor"/>
                            <path d="M11 0L20.5263 16.5L1.47372 16.5L11 0Z" fill="currentColor"/>
                            <path d="M11 49L1.47372 32.5H20.5263L11 49Z" fill="currentColor"/>
                        </svg>
                        <span class="dimension__text">
                            Wysokość:
                        </span>
                        <span class="dimension__value">
                            <?php the_field('height'); ?>
                        </span>
                    </div>
                    <div class="dimension glass-thickness">
                        <svg class="dimension__icon" width="49" height="22" viewBox="0 0 49 22" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path d="M27 11L43.5 1.47372V20.5263L27 11Z" fill="currentColor"/>
                            <path d="M22 11L5.5 20.5263V1.47372L22 11Z" fill="currentColor"/>
                            </svg>
                        </span>
                        <span class="dimension__text">
                            Grubość szkła:
                        </span>
                        <span class="dimension__value">
                            <?php the_field('glass_thickness'); ?>
                        </span>
                    </div>
                </div>

                <div class="offer-details container-flex-column flex-end align-flex-end color-text-secondary">
                    <?php
                    if (get_field('non-standard_shape')) { ?>
                        <p> Akwarium o niestandardowym kształcie! </p>
                        <?php if(get_field('tank_type')) echo '<p>Kształt ' . get_field('tank_type') . '</p>'; ?>
                    <?php } ?>
                </div>
            </div>           
        <?php } ?>
    

    <?php get_footer();
?>