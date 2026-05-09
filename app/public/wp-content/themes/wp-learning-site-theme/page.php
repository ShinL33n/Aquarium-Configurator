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
            </div>

        <?php 
        } ?>
    
    
    <?php
    get_footer();
?>