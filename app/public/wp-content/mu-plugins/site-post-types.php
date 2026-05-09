<?php

function site_post_types() {
    register_post_type('offer', array(
        'show_in_rest' => true,
        'public' => true,
        'has_archive' => true,
        'menu_icon' => 'dashicons-list-view',
        'labels' => array(
            'name' => 'Oferty',
            'add_new_item' => 'Dodaj Nową Ofertę',
            'add_new' => 'Dodaj Ofertę',
            'edit_items' => 'Edytuj Ofertę',
            'all_items' => 'Wszystkie Oferty',
            'singular_name' => 'Oferta'
        ),
        'rewrite' => array(
            'slug' => 'oferty'
        ),
        'supports' => array(
            'title',
            'editor',
            'excerpt'
        )
    ));
}

add_action('init', 'site_post_types');

?>