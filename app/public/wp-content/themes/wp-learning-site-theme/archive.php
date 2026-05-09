<?php
    get_header(); ?>
        
    <?php 
        $currentPage = get_queried_object();
        show_hierarchy_menu($currentPage);
        ?>

        <div class="page-heading full-width flow-grid" style="background-image: url(<?php echo get_theme_file_uri('/imgs/background-page-fish-10.jpg')?>)">
            <h1 class="title"><?php the_archive_title(); ?></h1>
            <p class="sub-heading"><?php the_archive_description(); ?></p>
        </div>

        <div class="generic-content align-text-justify">
            <?php
            while(have_posts()){
                the_post(); ?>

                <div class="post-card">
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
                </div>

            <?php 
            } ?>
        </div>

        

        <br>
        <H3>-------------------------</H3>
        <h3>MENU DO SORTOWANIA POSTÓW</h3>
        <br>
        
        <?php echo paginate_links(); ?>
    

    <?php
    get_footer();
?>
