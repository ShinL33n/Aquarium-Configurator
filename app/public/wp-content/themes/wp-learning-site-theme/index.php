<?php
    get_header(); ?>
   
        <?php 
        $currentPage = get_queried_object();
        show_hierarchy_menu($currentPage);
        ?>

        <div class="page-heading full-width flow-grid" style="background-image: url(<?php echo get_theme_file_uri('/imgs/background-page-fish-10.jpg')?>)">
            <h1 class="title">realizacje</h1>
            <p class="sub-heading">zanóż się w galerii zrealizowanych przez nas zbiorników.</p>
        </div>

        <div class="generic-content align-text-justify">
            <?php 
            show_navigation_menu($currentPage);

            setup_postdata(get_post(get_option('page_for_posts'))); 
            the_content();
            wp_reset_postdata();
            
            while(have_posts()){
                the_post(); ?>

                <div class="post-card container-flex-row align-flex-stretch gap-s align-text-left">
                    <a href="<?php echo get_permalink(); ?>" class="post-card__img container-flex-row gap-s">
                        <img src="<?php echo get_theme_file_uri('/imgs/Fish_Tank_Default_Img.png'); ?>" />
                        <img src="<?php echo get_theme_file_uri('/imgs/Fish_Tank_Default_Img.png'); ?>" />
                    </a>
                    <div class="post-card__content container-flex-column flex-start align-flex-start">
                        <div class="post-title">
                            <a class="subtitle" href="<?php echo get_permalink(); ?>"><?php the_title();?></a>
                        </div>
                        <div class="post-meta-info">
                            <p class="small">
                            Dodano <?php the_time('F j Y \r\ok\u');?>
                            przez <?php the_author_posts_link(); ?>
                            w kategorii <?php echo get_the_category_list(', '); ?>
                            </p>
                        </div>
                        <div class="post-description">
                            <?php 
                            if(has_excerpt()) {
                                echo '<a href="' . get_permalink() . '" class="color-text-secondary">' . get_the_excerpt() . '</a>';
                            }
                            else {
                                echo '<a href="' . get_permalink() . '" class="color-text-secondary">' . wp_trim_words(get_the_excerpt(), 16) . '</a>';
                            }
                            ?>
                        </div>
                        <div class="post-img-nav container-flex-row gap-s">
                            <span class="arrow-left bg-secondary color-white"><</span>
                            <span class="arrow-right bg-secondary color-white">></span>
                        </div>
                    </div>
                </div>


                <!-- <div class="post-card">
                    <h2><a href="<?php echo get_permalink(); ?>"><?php the_title();?></a></h2>

                    <h5>
                        Dodano <?php the_time('F j Y \r\ok\u');?>
                        przez <?php the_author_posts_link(); ?> 
                        w kategorii <?php echo get_the_category_list(', '); ?>
                    </h5>

                    <h3 class="content-text">
                        <?php 
                        if(has_excerpt()) {
                            echo get_the_excerpt();
                        }
                        else {
                            echo wp_trim_words(get_the_excerpt(), 16);
                        }
                        ?>
                    </h3>

                    <h5><a href="<?php echo get_permalink(); ?>">Czytaj dalej...</a></h5>
                </div> -->

            <?php } ?>

            <!-- <br>
            <H3>-------------------------</H3>
            <h3>MENU DO SORTOWANIA POSTÓW</h3>
            <br> -->
            
            <?php echo paginate_links(); ?>
        </div>

    <?php
    get_footer();
?>
