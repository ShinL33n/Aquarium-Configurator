<?php
    get_header();
    ?>

        <div class="hero full-width flow-grid bg-primary">
            <div class="container-flex-row gap-m">
                <div class="hero__text col">
                    <h1 class="title"><span class="br">akwarium</span><span class="br">na <span class="text-gradient__s-a">twój</span></span><span class="br">wymiar</span></h1>
                    <p class="subtitle">wprowadź wymiary zbiornika i sprawdź cenę już dziś!</p>
                    <div class="container-flex-row gap-m flex-start small-screen">
                        <a href="#" class="btn btn-main"><span>do dzieła!</span></a>
                        <a href="#" class="btn btn-secondary"><span>zadaj pytanie</span></a>
                    </div>  
                </div>
                <div class="hero__img col">
                    <img class="img" src="<?php echo get_theme_file_uri('/imgs/fish_hero_img.png')?>" alt="fish" />
                </div>
            </div>
        </div>

        <div class="generic-content container-flex-column">

            <div class="generic-content__section container-flex-column row"> 
                <h2 class="heading row">rodzaje szkła</h2>
                <div class="container-flex-row row gap-s card-container">
                    <div class="card col">1</div>
                    <div class="card col">2</div>
                    <div class="card col">3</div>
                </div>
            </div>

            <div class="generic-content__section container-flex-row align-flex-stretch gap-m bg-accent section-color-container">
                <div class="section__text half col container-flex-column align-flex-start">
                    <h2 class="heading row">kim jesteśmy?</h2>
                    <p class="row">Jesteśmy firmą zajmującą się profesjonalnym montażem akwariów na zamówienie od 20XX roku. Oferujemy klejenie prostych akwariów słodkowodnych, bardziej skomplikowanych zbiorników morskich jak i  w pełni niestandardowych konstrukcji opisanych przez klienta.</p>
                    <p class="small row">Zależy Ci na niestandardowym zbiorniku? <a href="<?php echo site_url('/kontakt/formularz-kontaktowy/') ?>"><span class="color-white">Skontaktuj się z nami</span></a>, omówimy szczegóły, ustalimy cenę i wykonamy twoje wymarzone akwarium!</p>
                </div>
                <div class="section__content half col container-flex-row gap-xs">
                    <div class="preview-card pc-left col"></div>
                    <div class="preview-card pc-mid col"></div>
                    <div class="preview-card pc-right col"></div>
                </div>
            </div>

            <div class="generic-content__section container-flex-column row">
                <h2 class="heading row">rodzaje zbiorników</h2>
                <div class="container-flex-row row gap-s card-container">
                    <div class="card col">1</div>
                    <div class="card col">2</div>
                    <div class="card col">3</div>
                    <div class="card col">4</div>
                </div>
            </div>

            <div class="generic-content__section container-flex-row align-flex-start gap-m bg-accent section-color-container">
                <div class="section__text one-third col container-flex-column flex-stretch">
                    <h2 class="heading"><span class="text-gradient__w-s">akwaria</span> zrealizowane przez nas</h2>
                    <p style="justify-self: flex-end">Zanurz się w galerii zrealizowanych przez nas zbiorników.</p>
                </div>
                <div id="RealizationsGallery" class="section__content two-thirds col container-flex-row gap-xs card-container">
                    <div class="card card-small col">1</div>
                    <div class="card card-small col">2</div>
                    <div class="card card-small col">3</div>
                    <div class="card card-small col">4</div>
                    <div class="card card-small col">5</div>
                    <div class="card card-small col">6</div>
                </div>
            </div>

            <div class="generic-content__section container-flex-row align-flex-stretch gap-m" style="width: 100%    ">
                <div class="section__text one-third col container-flex-column flex-start align-flex-start">
                    <h2 class="heading">FAQ</h2>
                    <p style="margin-bottom: var(--gap-m)">Odpowiedzi do najczęściej zadawanych pytań.</p>
                    <p class="small" style="margin-top: auto">Nie znalazłeś odpowiedzi na swoje pytanie?<a href="<?php echo site_url('/kontakt/formularz-kontaktowy/') ?>"><span class="color-black"> Zadaj nam je!</span></a></p>
                </div> 
                <div class="section__content two-thirds col container-flex-column gap-xs align-flex-start card-container">
                    <div class="card-long col">
                        <label class="card-long__header breakout-text">Pytanie #1</label>
                        <div class="card-long__content">
                            <p>Lorem ipsum dolor, sit amet consectetur adipisicing elit. Tempore placeat at quis? Ullam, quidem in! Ipsa, id distinctio nulla expedita, laborum repudiandae facilis, excepturi numquam aperiam deleniti aliquid alias saepe!</p>
                        </div>
                    </div>
                    <div class="card-long col">
                        <label class="card-long__header breakout-text">Pytanie #2</label>
                        <div class="card-long__content">
                            <p>Lorem ipsum dolor, sit amet consectetur adipisicing elit. Tempore placeat at quis? Ullam, quidem in! Ipsa, id distinctio nulla expedita, laborum repudiandae facilis, excepturi numquam aperiam deleniti aliquid alias saepe!</p>                        
                        </div>
                    </div>
                    <div class="card-long col">
                        <label class="card-long__header breakout-text">Pytanie #3</label>
                        <div class="card-long__content">
                            <p>Lorem ipsum dolor, sit amet consectetur adipisicing elit. Tempore placeat at quis? Ullam, quidem in! Ipsa, id distinctio nulla expedita, laborum repudiandae facilis, excepturi numquam aperiam deleniti aliquid alias saepe!</p>                        
                        </div>
                    </div>
                    <div class="card-long col">
                        <label class="card-long__header breakout-text">Pytanie #4</label>
                        <div class="card-long__content">
                            <p>Lorem ipsum dolor, sit amet consectetur adipisicing elit. Tempore placeat at quis? Ullam, quidem in! Ipsa, id distinctio nulla expedita, laborum repudiandae facilis, excepturi numquam aperiam deleniti aliquid alias saepe!</p>                        
                        </div>
                    </div>
                    <div class="card-long col">
                        <label class="card-long__header breakout-text">Pytanie #5</label>
                        <div class="card-long__content">
                            <p>Lorem ipsum dolor, sit amet consectetur adipisicing elit. Tempore placeat at quis? Ullam, quidem in! Ipsa, id distinctio nulla expedita, laborum repudiandae facilis, excepturi numquam aperiam deleniti aliquid alias saepe!</p>                        
                        </div>
                    </div>
                    <script>
                        document.querySelectorAll('.section__content .card-long').forEach(function(card) {
                            card.addEventListener('click', function(event) {
                                if (event.target === card || event.target.matches('card::after')) {
                                    card.classList.toggle('open');
                                }
                            });
                        });
                    </script>
                </div>
            </div>

            <div class="generic-content__section container-flex-row align-flex-stretch gap-m bg-accent section-color-container">
                <div class="section__text one-third col container-flex-column align-flex-start">
                    <div>
                        <h2 class="heading">skontaktuj się z nami!</h2>
                        <ul id="QuestionsList">
                            <li><p>Kreator to za dla Ciebie za mało?</p></li>
                            <li><p>Marzy Ci się skomplikowany zbiornik?</p></li>
                            <li><p>Nie jesteś pewien jakiej grubości szkło jest odpowiednie do twojego akwarium?</p></li>
                            <li><p>Masz zupełnie inne pytanie?</p></li>
                        </ul>
                    </div>

                    <div style="margin-top: auto; margin-bottom: auto;">
                        <h3 class="breakout-text">Skorzystaj z formularza kontaktowego!</h3>
                        <p class="small">i znajdź odpowiedź na swoje pytanie</p>
                        <ul id="InstructionsList">
                            <li><p>​​Wybierz odpowiedni temat.</p></li>
                            <li><p>Wpisz swoje dane.</p></li>
                            <li><p>Zadaj pytanie.</p></li>
                            <li><p>Poczekaj na odpowiedź!</p></li>
                        </ul>
                    </div>
                </div>
                <div class="section__content two-thirds col container-flex-row gap-xs" style="height: 500px"> <!-- !!! -->
                    <div class="col" style="
                        background-color: var(--secondary-color);
                        border-radius: var(--gap-s);
                        height: 100%;
                    ">[form]</div>
                </div>
            </div>
        </div>

<?php
    get_footer();
    ?>