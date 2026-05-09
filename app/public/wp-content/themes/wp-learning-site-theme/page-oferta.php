<?php
    get_header(); ?>

        <?php
        while(have_posts()){
            the_post(); ?>
            
            <?php 
            $currentPage = get_queried_object();
            show_hierarchy_menu($currentPage);
            ?>

            <div class="page-heading full-width flow-grid" style="background-image: url(<?php echo get_theme_file_uri('/imgs/background-page-fish-10.jpg')?>)">
                <!-- <div class="page-heading__bg-image" style="background-image: url(<?php echo get_theme_file_uri('/imgs/background-page-fish-10.jpg')?>)"></div> -->
                <h1 class="title"><?php the_title();?></h1>
                <p class="sub-heading">replace later</p>
            </div>

            <div class="generic-content align-text-justify">
                <?php show_navigation_menu($currentPage); ?>
                <?php the_content();?>

                <?php 
                $offertsPreview = new WP_Query(array(
                    'paged' => get_query_var('paged', 1),
                    'post_type' => 'offer',
                    'posts_per_page' => 3,
                    'meta_query' => array(
                        array(
                            'key' => 'availability',
                            'compare' => '!=',
                            'value' => '0',
                            'type' => 'binary'
                    ))
                )); 
                wp_reset_postdata(); ?>

                <h2 id="offers-listing-label" class="sub-heading align-text-left"><a href="<?php echo get_post_type_archive_link('offer'); ?>">sprawdź nasze gotowe zbiorniki:</a></h2>
                <div class="offers-listing-preview align-text-left">
                    <?php
                    while($offertsPreview->have_posts()){
                        $offertsPreview->the_post(); 
                        $image = get_field('tank_image'); ?>

                        <div class="offer-card container-flex-row align-flex-stretch gap-s">
                            <a href="<?php echo get_permalink(); ?>" class="offer-card__img col container-flex-column flex-center"  style="background-image: url(
                             <?php 
                                if ($image) echo esc_url($image['url']);
                                else        echo get_theme_file_uri('/imgs/Fish_Tank_Default_Img.png');
                                ?>
                            )"></a>
                            <div class="offer-card__content">
                                <div class="offer-title">
                                    <a href="<?php echo get_permalink(); ?>" class="breakout-text"><?php the_field('offer_title'); ?></a>
                                </div>
                                <div class="offer-meta-info">
                                    <p class="tiny"><?php the_time('F j Y\r. \o G:i');?></p>
                                </div>
                                <div class="offer-description">
                                    <a href="<?php echo get_permalink(); ?>"><?php echo wp_trim_words(get_field('offer_content'), 8); ?></a>
                                </div>
                                <div class="offer-dimensions">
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
                            </div>
                            <div class="offer-card__details container-flex-column align-flex-end align-text-right">

                                <div class="details__icon container-flex-column bg-secondary">
                                    <?php the_field('capacity'); ?>l
                                </div>
                                <?php
                                if (get_field('non-standard_shape')) { ?>
                                    <div class="details__non-standard-tank-info small">
                                        <div class="tank-shape-warning">
                                            <p> Akwarium o niestandardowym kształcie! </p>
                                        </div>
                                        <div class="tank-shape-info">
                                            <?php if(get_field('tank_type')) echo '<p>Kształt ' . get_field('tank_type') . '</p>'; ?>
                                        </div>
                                    </div>
                                <?php } ?>
                            </div>
                        </div>
                    <?php } ?>
                </div>
            </div>

            
            


            <!--
            <?php 
            if(is_page('o-nas/oferta')) {
                $offertsPreview = new WP_Query(array(
                    'paged' => get_query_var('paged', 1),
                    'post_type' => 'offer',
                    'posts_per_page' => 2,
                    'meta_query' => array(
                        array(
                            'key' => 'availability',
                            'compare' => '!=',
                            'value' => '0',
                            'type' => 'binary'
                    ))
                )); 
                wp_reset_postdata(); ?>

                <div class="offers-listing">
                    <h2 class="extra-bold-font-weight">Sprawdź nasze gotowe zbiorniki:</h2>

                    <?php
                    while($offertsPreview->have_posts()){
                        $offertsPreview->the_post(); 
                        $image = get_field('tank_image'); ?>

                        <a href="<?php echo get_permalink(); ?>">
                            <div class="post-card">
                                <div class="card-img">
                                    <?php 
                                    if ($image) echo '<img src="' . esc_url($image['url']) . '" alt="' . esc_attr($image['alt']) . '" />';
                                    else        echo '<img src="' . get_theme_file_uri('/imgs/Fish_Tank_Default_Img.png') . '" />';
                                    ?>
                                </div>
                                <div class="card-main-content">
                                    <div class="offer-title">
                                        <?php the_field('offer_title'); ?>
                                    </div>
                                    <div class="meta-info">
                                        <?php the_time('F j Y\r. \o G:i');?>
                                    </div>
                                    <div class="offer-content">
                                        <?php the_field('offer_content'); ?>
                                    </div>
                                    <div class="tank-dimensions">
                                        <div class="list-row">
                                            <span class="list-icon">
                                                <svg class="list-icon-svg" width="49" height="22" viewBox="0 0 49 22" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                <rect x="13" y="7" width="23" height="8" fill="currentColor"/>
                                                <path d="M49 11L32.5 20.5263V1.47372L49 11Z" fill="currentColor"/>
                                                <path d="M0 11L16.5 1.47372V20.5263L0 11Z" fill="currentColor"/>
                                                </svg>
                                            </span>
                                            <span class="list-text">
                                                Długość:
                                            </span>
                                            <span class="list-value"><?php the_field('length'); ?></span>
                                        </div>
                                        <div class="list-row">
                                            <span class="list-icon">
                                                <svg class="list-icon-svg" width="51" height="51" viewBox="0 0 51 51" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                <rect x="14.1421" y="30.4055" width="23" height="8" transform="rotate(-45 14.1421 30.4055)" fill="currentColor"/>
                                                <path d="M42.4264 7.77817L37.4952 26.1815L24.023 12.7093L42.4264 7.77817Z" fill="currentColor"/>
                                                <path d="M7.77822 42.4264L12.7094 24.0231L26.1816 37.4953L7.77822 42.4264Z" fill="currentColor"/>
                                                </svg>

                                            </span>
                                            <span class="list-text">
                                                Szerokość:
                                            </span>
                                            <span class="list-value"><?php the_field('width'); ?></span>
                                        </div>
                                        <div class="list-row">
                                            <span class="list-icon">
                                                <svg class="list-icon-svg" width="22" height="49" viewBox="0 0 22 49" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                <rect x="7" y="36" width="23" height="8" transform="rotate(-90 7 36)" fill="currentColor"/>
                                                <path d="M11 0L20.5263 16.5L1.47372 16.5L11 0Z" fill="currentColor"/>
                                                <path d="M11 49L1.47372 32.5H20.5263L11 49Z" fill="currentColor"/>
                                                </svg>
                                            </span>
                                            <span class="list-text">
                                                Wysokość:
                                            </span>
                                            <span class="list-value"><?php the_field('height'); ?></span>
                                        </div>
                                    </div>
                                    <div class="tank-glass-thickness">
                                        <div class="list-row">
                                            <span class="list-icon">
                                                <svg class="list-icon-svg" width="49" height="22" viewBox="0 0 49 22" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                <path d="M27 11L43.5 1.47372V20.5263L27 11Z" fill="currentColor"/>
                                                <path d="M22 11L5.5 20.5263V1.47372L22 11Z" fill="currentColor"/>
                                                </svg>
                                            </span>
                                            <span class="list-text">
                                                Grubość szkła:
                                            </span>
                                            <span class="list-value"><?php the_field('glass_thickness'); ?></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="card-info-content">
                                    <div class="capacity-icon">
                                        <span class="circle">
                                            <?php the_field('capacity'); ?>l
                                        </span>
                                    </div>
                                    <?php
                                    if (get_field('non-standard_shape')) { ?>
                                        <div class="non-standard-tank-info">
                                            <div class="tank-shape-warning">
                                                Akwarium o niestandardowym kształcie!
                                            </div>
                                            <div class="tank-shape-info">
                                                <?php if(get_field('tank_type')) echo '<br>Kształt ' . get_field('tank_type'); ?>
                                            </div>
                                        </div>
                                    <?php }?>
                                </div>
                            </div>
                        </a>                        

                    <?php 
                    }

                    echo paginate_links(array(
                        'total' => $offertsPreview->max_num_pages
                    ));

                echo '</div>';
            } ?>

        ?> -->
        <?php } ?>
    
    
    <?php
    get_footer();
?>