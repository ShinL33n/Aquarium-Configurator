<?php
    get_header(); ?>
            
        <!-- <?php 
        $currentPage = get_queried_object();
        show_hierarchy_menu($currentPage);
        ?> -->

        <div class="page-heading full-width flow-grid" style="background-image: url(<?php echo get_theme_file_uri('/imgs/background-page-fish-10.jpg')?>)">
                <!-- <div class="page-heading__bg-image" style="background-image: url(<?php echo get_theme_file_uri('/imgs/background-page-fish-10.jpg')?>)"></div> -->
                <h1 class="title">oferty gotowych zbiorników</h1>
            <p class="sub-heading">nowe zbiorniki, które zostały u nas</p>
        </div>


        <div class="generic-content align-text-left offers-listing breakout">
            <?php
            while(have_posts()) {
                the_post(); 
                $image = get_field('tank_image'); ?>

                <div class="offer-card container-flex-row align-flex-stretch gap-s">
                    <a href="<?php echo get_permalink(); ?>" class="offer-card__img col container-flex-column flex-center">
                        <?php 
                        if ($image) echo '<img src="' . esc_url($image['url']) . '" alt="' . esc_attr($image['alt']) . '" />';
                        else        echo '<img src="' . get_theme_file_uri('/imgs/Fish_Tank_Default_Img.png') . '" />';
                        ?>
                    </a>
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

                <!-- <a href="<?php echo get_permalink(); ?>">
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
                </a> -->
        
    <!-- </div> -->

    

    <!-- <div class="page-content">
        
        ///<?php 
        function get_the_capacity($length, $width, $height) {
                return $length * $width * $height / 1000;
            }
        ?>///
        

        <div class="page-heading">
            <div class="bg-image" style="background-image: url(<?php echo get_theme_file_uri('/imgs/Fish_Bg.jpg')?>);"></div>
            <h1>Oferty Gotowych Zbiorników</h1>
            <h3 class="light-font-weight">Nowe zbiorniki, które zostały u nas.</h3>
        </div>

        <div class="offers-listing">
            <?php
            while(have_posts()){
                the_post();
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
                    
            <?php } ?>
        </div>

       
        
        <?php echo paginate_links(); ?>
     </div> -->

    <?php
    get_footer();
?>






<!-- 
 <div class="card-img">
                        <?php 
                        if ($image) {
                            echo '<img src="' . esc_url($image['url']) . '" alt="' . esc_attr($image['alt']) . '" />';
                        }
                        else {
                            echo '<img src="' . get_theme_file_uri('/imgs/Fish_Tank_Default_Img.png') . '" />';
                        }
                        ?>
                    </div>
                    <div class="card-content">
                        <h2 class="heading">
                            <?php 
                            the_field('offer_title');
                            echo " ";
                            the_field('capacity');
                            // echo get_the_capacity(get_field('length'), get_field('width'), get_field('height'));
                            echo "l";
                            ?>
                        </h2>

                        <h5 class="meta-info">
                            Dodano <?php the_time('F j Y \r\ok\u');?>
                            o godz. <?php the_time('G:i');?>
                        </h5>

                        <h4 class="content-text">
                            <?php echo the_field('offer_content'); ?>
                        </h4>

                        <div class="dimensions"> 
                            <h3 class="content-text">
                                <?php 
                                echo '&harr; Długość: ' . get_field('length') . 'cm  <br>';
                                echo '&#10530; Szerokość: ' . get_field('width') . 'cm  <br>';
                                echo '&#8616; Wysokość: ' . get_field('height') . 'cm  <br>';
                                echo '&#8616; Grubość szkła: ' . get_field('glass_thickness') . 'mm';
                                ?>
                            </h3>
                            

                            <h2 class="capacity">
                                <span><?php echo get_the_capacity(get_field('length'), get_field('width'), get_field('height')); ?>l</span>
                                
                                <span><?php the_field('capacity'); ?>l</span>
                            </h2>
                        </div>

                        <?php
                        if (get_field('non-standard_shape')) {
                            echo '<h4> 🛇 Akwarium o niestandardowym kształcie! </h4>'; 
                            if(get_field('tank_type')) echo 'Zbiornik ' . get_field('tank_type');
                        }
                        ?>

                    </div> -->