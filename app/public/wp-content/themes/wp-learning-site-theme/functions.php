<?php

    function site_files(){
        // wp_enqueue_style( 'main-site-styles', get_theme_file_uri('/css/style.css'));
        // wp_enqueue_style( 'landing-page-site-styles', get_theme_file_uri('/css/front-page.css'));
        // wp_enqueue_style( 'blog-site-styles', get_theme_file_uri('/css/blog.css'));
        // wp_enqueue_style( 'page-site-styles', get_theme_file_uri('/css/page.css'));
        // wp_enqueue_style( 'single-site-styles', get_theme_file_uri('/css/single.css'));
        // wp_enqueue_style( 'header-site-styles', get_theme_file_uri('/css/header.css'));
        // wp_enqueue_style( 'footer-site-styles', get_theme_file_uri('/css/footer.css'));
        // wp_enqueue_style( 'archive-offer-site-styles', get_theme_file_uri('/css/archive-offer.css'));
        // wp_enqueue_style( 'aquarium-creator-site-styles', get_theme_file_uri('/css/zaprojektuj-akwarium.css'));
        
        wp_enqueue_style( 'global-site-styles', get_theme_file_uri('/css/global.css'));
        wp_enqueue_style( 'layout-styles', get_theme_file_uri('/css/style.css'));
        wp_enqueue_style( 'header-styles', get_theme_file_uri('/css/header.css'));
        wp_enqueue_style( 'front-page-styles', get_theme_file_uri('/css/front-page.css'));
        wp_enqueue_style( 'footer-styles', get_theme_file_uri('/css/footer.css'));
        wp_enqueue_style( 'page-styles', get_theme_file_uri('/css/page.css'));
        wp_enqueue_style( 'offers-styles', get_theme_file_uri('/css/archive-offer.css'));
        wp_enqueue_style( 'offer-styles', get_theme_file_uri('/css/single-offer.css'));
        wp_enqueue_style( 'realizations-styles', get_theme_file_uri('/css/index.css'));

        wp_enqueue_style( 'calculator-styles', get_theme_file_uri('/css/zaprojektuj-akwarium.css'));
    }

    add_action('wp_enqueue_scripts', 'site_files');

    function site_features(){
        register_nav_menu( 'headerMenuLocation', 'Menu Nawigacyjne W Nagłówku Strony' );
        register_nav_menu( 'pagesFooterMenuLocation', 'Menu Nawigacyjne W Stopce Strony (Wybrane Strony)');
        register_nav_menu( 'linksFooterMenuLocation', 'Menu Nawigacyjne W Stopce Strony (Linki Zewnętrzne)');
        register_nav_menu( 'policyFooterMenuLocation', 'Menu Nawigacyjne W Stopce Strony (Polityka Strony)');
        add_theme_support('title-tag');
    }

    add_action('after_setup_theme', 'site_features');


    function ww_load_dashicons(){
        wp_enqueue_style('dashicons');
    }

    add_action('wp_enqueue_scripts', 'ww_load_dashicons');

    function site_adjust_queries($query) {
        if(!is_admin() AND is_post_type_archive('offer') AND $query->is_main_query()) {
            $query->set('meta_key', 'capacity');
            $query->set('orderby', 'meta_value_num');
            $query->set('order', 'DESC');
            $query->set('meta_query', array(
                array(
                    'key' => 'availability',
                    'compare' => '!=',
                    'value' => '0',
                    'type' => 'binary'
            )));
        }
    }

    add_action('pre_get_posts', 'site_adjust_queries');

    function calculate_capacity($post_id) {
        if (defined('DOING_AUTOSAVE') AND DOING_AUTOSAVE) {
            return;
        }

        $length = get_field('length', $post_id);
        $width = get_field('width', $post_id);
        $height = get_field('height', $post_id);

        if($length AND $width AND $height AND (!get_field('non-standard_shape', $post_id) OR get_field('capacity', $post_id) == null)) {
            $capacity = $length * $width * $height / 1000;

            $capacity_rounded = is_float($capacity) ? number_format($capacity, 1, '.') : $capacity;

            update_field('capacity', $capacity_rounded, $post_id);
        } 
    }

    add_action('acf/save_post', 'calculate_capacity', 20);

    // // TO IMPLEMENT
    // function filter_offer_archive_page($query, $filter_value, $order) {
    //     if(!is_admin() AND is_post_type_archive('offer') AND $query->is_main_query()) {
    //                 $query->set('meta_key', $filter_value);
    //                 $query->set('orderby', 'meta_value_num');
    //                 $query->set('order', $order);
    //             }
    // }


    function get_page_parents($page) {
        $breadcrumb = [];
        
        // Adding current (lowest in hierarchy) page
        $breadcrumb[] = '<a href="' . get_permalink($page->ID) . '">' . get_the_title($page->ID) . '</a>';

        $pageParentId = wp_get_post_parent_id($page->ID);

        while($pageParentId) {
            $pageParent = get_post($pageParentId);
            // Adding parents of the lowest in hierarchy page
            $breadcrumb[] = '<a href="' . get_permalink($pageParent->ID) . '">' . get_the_title($pageParent->ID) . '</a>';
            $pageParentId = wp_get_post_parent_id($pageParent->ID);
        }

        return array_reverse($breadcrumb);
    }

    function get_top_parent($page) {
        
        $pageParentId = wp_get_post_parent_id($page->ID);

        while($pageParentId) {
            $page = get_post($pageParentId);
            $pageParentId = wp_get_post_parent_id($page->ID);
        }

        return $page->ID;
    }

    function show_navigation_menu($currentPage) {
        if($currentPage != null){
            $topParent = get_top_parent($currentPage);  

            if(wp_get_post_parent_id($currentPage->ID) or get_pages(array('child_of' => $currentPage->ID))) {
                    echo '<ul class="side-menu">';
                    // echo '<li><h3>ZOBACZ</h3></li>';
                    echo '<li><h3><a href="'. get_permalink($topParent) .'">'. get_the_title($topParent) .'</a></h3></li>';
                    
                    // echo '<li><a href="'. get_permalink() .'"><h3>'. get_the_title($topParent) .'</h3></a></li>';
                    wp_list_pages(array(
                        'title_li' => NULL,
                        'child_of' => ($topParent),
                        'sort_column' => 'menu_order'
                    )); 
                    echo '</ul>';
                }
        }
    }

    function show_hierarchy_menu($currentPage) {
        if($currentPage != null){
            $pageHierarchy = get_page_parents($currentPage);         
            
            if (count($pageHierarchy) > 1) {
                echo '<div class="hierarchy-navigation">';
                echo implode(' ', $pageHierarchy);
                echo '</div>';
                ?> 
                <script>
                    document.querySelectorAll('li:has(ul.children)').forEach(function(li) {
                        li.addEventListener('click', function(event) {
                            if (event.target === li || event.target.matches('li::after')) {
                                li.classList.toggle('open');
                            }
                        });
                    });
                </script>
                <?php
            }
        }
    }



?>