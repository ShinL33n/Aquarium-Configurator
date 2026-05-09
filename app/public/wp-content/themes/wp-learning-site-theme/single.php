<?php
    get_header(); ?>

        <?php 
        $blogPageId = get_option('page_for_posts'); 
        $blogParentId = wp_get_post_parent_id($blogPageId);
        ?> 
        <div class="hierarchy-navigation">
            <a href="<?php echo get_permalink($blogParentId); ?>"><?php echo get_the_title($blogParentId);?></a>
            <a href="<?php echo get_permalink($blogPageId); ?>"><?php echo get_the_title($blogPageId);?></a>
            <a href="<?php echo get_permalink()?>"><?php the_title() ?></a>
        </div>

        <?php
        while(have_posts()){
            the_post(); ?>
            
            <div class="page-heading full-width flow-grid" style="background-image: url(<?php echo get_theme_file_uri('/imgs/background-page-fish-10.jpg')?>)">
                <h1 class="title"><?php the_title();?></h1>
                <p class="sub-heading">replace later</p>
            </div>

            <div class="generic-content align-text-justify">
                <?php the_content();?>
            </div>

        <?php 
        } ?>

    <?php get_footer();
?>