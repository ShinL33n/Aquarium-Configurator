<?php
    get_header(); ?>

        <?php
        while(have_posts()){
            the_post(); ?>

            <div class="page-heading full-width flow-grid" style="background-image: url(<?php echo get_theme_file_uri('/imgs/background-page-fish-10.jpg')?>)">
                <!-- <div class="page-heading__bg-image" style="background-image: url(<?php echo get_theme_file_uri('/imgs/background-page-fish-10.jpg')?>)"></div> -->
                <h1 class="title">kreator akwarium</h1>
                <p class="sub-heading">wpisz wymiary i sprawdź cenę!</p>
            </div>

            <div class="generic-content align-text-left calculator-section breakout gap-l">
                <div class="calculator-section__inputs container-flex-column">
                    <h2 class="heading">
                        ustaw porządane parametry zbiornika.
                    </h2>

                    <div class="parameters container-flex-row gap-m">
                        <div class="parameter-field container-flex-column align-flex-start">
                            <label for="length-input-field" class="label-field">
                                <span class="label-icon">x</span>
                                <span class="label-text">Długość</span>
                            </label>
                            <input type="number" inputmode="numeric" id="length-input-field" class="parameter-input number-input" name="length-input-field" min="1" max="1000" placeholder="cm" require />
                        </div>

                        <div class="parameter-field container-flex-column align-flex-start">
                            <label for="width-input-field" class="label-field">
                                <span class="label-icon">x</span>
                                <span class="label-text">Szerokość</span>
                            </label>
                            <input type="number" inputmode="numeric" id="width-input-field" class="parameter-input number-input" name="width-input-field" min="1" max="1000" placeholder="cm" require />
                        </div>

                        <div class="parameter-field container-flex-column align-flex-start">
                            <label for="height-input-field" class="label-field">
                                <span class="label-icon">x</span>
                                <span class="label-text">Wysokość</span>
                            </label>
                            <input type="number" inputmode="numeric" id="height-input-field" class="parameter-input number-input" name="height-input-field" min="1" max="1000" placeholder="cm" require />
                        </div>

                        <div class="parameter-field container-flex-column align-flex-start">
                            <label for="glass-thickness-select" class="label-field">
                                <span class="label-icon">x</span>
                                <span class="label-text">Grubość Szkła</span>
                            </label>
                            <select id="glass-thickness-select" class="parameter-input select" name="glass-thickness-select">
                                <option value="4">4mm</option>
                                <option value="5">5mm</option>
                                <option value="6">6mm</option>
                                <option value="8">8mm</option>
                                <option value="10">10mm</option>
                                <option value="12">12mm</option>
                                <option value="16">16mm</option>
                            </select>
                        </div>

                        <div class="parameter-field container-flex-column align-flex-start">
                            <label for="silicone-color-select" class="label-field">
                                <span class="label-icon">x</span>
                                <span class="label-text">Kolor Silikonu</span>
                            </label>
                            <select id="silicone-color-select" class="parameter-input select" name="silicone-color-select">
                                <option value="black">Czarny</option>
                                <option value="white">Biały</option>
                                <option value="transparent">Przezroczysty</option>
                            </select>
                        </div>

                        <div class="parameter-field container-flex-column align-flex-start">
                            <label for="glass-type-select" class="label-field">
                                <span class="label-icon">x</span>
                                <span class="label-text">Typ Szkła</span>
                            </label>
                            <select id="glass-type-select" id="glass-type-select" class="parameter-input select" name="glass-type-select">
                                <option value="float">Float</option>
                                <option value="optiwhite">OptiWhite</option>
                                <option value="mix">Połączone</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="calculator-section__visualization">
                    <svg width="100%" height="100%" viewBox="0 0 100 100" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path id="frontWallSvgPath" d="M100 16.75V66.75L33.5 100V50L100 16.75Z" fill="#93d2e0" fill-opacity="0.85"/>
                        <path id="leftWallSvgPath" d="M33.5 50V100L0 83.25V33.25L33.5 50Z" fill="#93d2e0" fill-opacity="0.7"/>
                        <path id="rightWallSvgPath" d="M66.5 0V50L100 66.75V16.75L66.5 0Z" fill="#93d2e0" fill-opacity="0.7"/>
                        <path id="rearWallSvgPath" d="M66.5 0V50L0 83.25V33.25L66.5 0Z" fill="#93d2e0" fill-opacity="0.5"/>
                        <path id="bottomWallSvgPath" d="M100 66.75L33.5 100L0 83.25L66.5 50L100 66.75Z" fill="#93d2e0" fill-opacity="0.25"/>
                    </svg>
                </div>

                <div class="calculator-section__glass-selection">
                    <div class="label-field">
                        <span class="label-icon breakout-text">x</span>
                        <span class="label-text breakout-text">Miksuj Szkło</span>
                    </div>
                    <div class="aquarium-grid">
                        <div></div>
                        <div class="wall">
                            <input type="checkbox" id="rear-wall" class="parameter-input" />
                        </div>
                        <div></div>
                        <div class="wall">
                            <input type="checkbox" id="left-wall" class="parameter-input" />
                        </div>
                        <div class="wall">
                            <input type="checkbox" id="middle-wall" class="parameter-input" />
                        </div>
                        <div class="wall">
                            <input type="checkbox" id="right-wall" class="parameter-input" />
                        </div>
                        <div></div>
                        <div class="wall">
                            <input type="checkbox" id="front-wall" class="parameter-input" />
                        </div>
                        <div></div>
                    </div>
                </div>

                <div class="calculator-section__summary">
                    <h3 class="breakout-text summary-heading">twoje akwarium wyniesie:</h3>
                    <p id="price-value" class="heading summary-price">--,-- pln</p>
                    <input type="submit" class="summary-button" value="Złóż Zamówienie" />
                    <p class="small summary-info">
                        <i>Po złożeniu zamówienia skontaktujemy się z tobą odnośnie szczegółów. Jeżeli masz wątpliwości
                        <a href="#"><u> zadaj nam o nie pytanie</u>.</a></i>
                    </p>

                    <!-- <div class="summary-text"><span>Twoje akwarium wyniesie:</span></div>
                    <div id="price-value" class="summary-value">--,-- zł</div>
                    <input type="submit" class="submit-btn" value="Złóż Zamówienie"/>
                    <div class="info"><span>Po złożeniu zamówienia, skontaktujemy się z tobą odnośnie szczegółów. Jeżeli masz wątpliwości 
                        <a href="#"><u>zadaj nam o nie pytanie</u>.</span></a>
                    </div> -->
                </div>
        </div>
                




            <!-- <div class="generic-content align-text-left calculator-section breakout">
                <div class="parameter-set-section">
                    <div class="section-header">
                        Ustaw porządane parametry zbiornika.
                    </div>
                    <div class="parameters">
                        <div class="input-field text-input">
                            <label for="length-input-field" class="label-field">
                                <span class="label-icon">x</span>
                                <span class="label-text">Długość</span>
                            </label>
                            <input type="number" inputmode="numeric" id="length-input-field" class="parameter-input number-input" name="length-input-field" min="1" max="1000" placeholder="cm" require />
                        </div>
                        <div class="input-field text-input">
                            <label for="width-input-field" class="label-field">
                                <span class="label-icon">x</span>
                                <span class="label-text">Szerokość</span>
                            </label>
                            <input type="number" inputmode="numeric" id="width-input-field" class="parameter-input number-input" name="width-input-field" min="1" max="1000" placeholder="cm" require />
                        </div>
                        <div class="input-field text-input">
                            <label for="height-input-field" class="label-field">
                                <span class="label-icon">x</span>
                                <span class="label-text">Wysokość</span>
                            </label>
                            <input type="number" inputmode="numeric" id="height-input-field" class="parameter-input number-input" name="height-input-field" min="1" max="1000" placeholder="cm" require />
                        </div>
                        <div class="input-field select-input">
                            <label for="glass-thickness-select" class="label-field">
                                <span class="label-icon">x</span>
                                <span class="label-text">Grubość Szkła</span>
                            </label>
                            <select id="glass-thickness-select" class="parameter-input select" name="glass-thickness-select">
                                <option value="4">4mm</option>
                                <option value="5">5mm</option>
                                <option value="6">6mm</option>
                                <option value="8">8mm</option>
                                <option value="10">10mm</option>
                                <option value="12">12mm</option>
                                <option value="16">16mm</option>
                            </select>
                        </div>
                        <div class="input-field select-input">
                            <label for="silicone-color-select" class="label-field">
                                <span class="label-icon">x</span>
                                <span class="label-text">Kolor Silikonu</span>
                            </label>
                            <select id="silicone-color-select" class="parameter-input select" name="silicone-color-select">
                                <option value="black">Czarny</option>
                                <option value="white">Biały</option>
                                <option value="transparent">Przezroczysty</option>
                            </select>
                        </div>
                        <div class="input-field select-input">
                            <label for="glass-type-select" class="label-field">
                                <span class="label-icon">x</span>
                                <span class="label-text">Typ Szkła</span>
                            </label>
                            <select id="glass-type-select" id="glass-type-select" class="parameter-input select" name="glass-type-select">
                                <option value="float">Float</option>
                                <option value="optiwhite">OptiWhite</option>
                                <option value="mix">Połączone</option>
                            </select>
                        </div>
                    </div>
                </div>
                <div class="visualization-section">
                    <svg width="100%" height="100%" viewBox="0 0 100 100" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path id="frontWallSvgPath" d="M100 16.75V66.75L33.5 100V50L100 16.75Z" fill="#ABE1ED" fill-opacity="0.85"/>
                        <path id="leftWallSvgPath" d="M33.5 50V100L0 83.25V33.25L33.5 50Z" fill="#ABE1ED" fill-opacity="0.7"/>
                        <path id="rightWallSvgPath" d="M66.5 0V50L100 66.75V16.75L66.5 0Z" fill="#ABE1ED" fill-opacity="0.7"/>
                        <path id="rearWallSvgPath" d="M66.5 0V50L0 83.25V33.25L66.5 0Z" fill="#ABE1ED" fill-opacity="0.5"/>
                        <path id="bottomWallSvgPath" d="M100 66.75L33.5 100L0 83.25L66.5 50L100 66.75Z" fill="#ABE1ED" fill-opacity="0.25"/>
                    </svg>
                </div>
                <div class="glass-select-section">
                    <div class="label-field">
                        <span class="label-icon">x</span>
                        <span class="label-text">Miksuj Szkło</span>
                    </div>
                    <div class="aquarium-grid">
                        <div></div>
                        <div class="wall">
                            <input type="checkbox" id="rear-wall" class="parameter-input" />
                        </div>
                        <div></div>
                        <div class="wall">
                            <input type="checkbox" id="left-wall" class="parameter-input" />
                        </div>
                        <div class="wall">
                            <input type="checkbox" id="middle-wall" class="parameter-input" />
                        </div>
                        <div class="wall">
                            <input type="checkbox" id="right-wall" class="parameter-input" />
                        </div>
                        <div></div>
                        <div class="wall">
                            <input type="checkbox" id="front-wall" class="parameter-input" />
                        </div>
                        <div></div>
                    </div>
                </div>
                <div class="summary-section">
                    <div class="summary-text"><span>Twoje akwarium wyniesie:</span></div>
                    <div id="price-value" class="summary-value">--,-- zł</div>
                    <input type="submit" class="submit-btn" value="Złóż Zamówienie"/>
                    <div class="info"><span>Po złożeniu zamówienia, skontaktujemy się z tobą odnośnie szczegółów. Jeżeli masz wątpliwości 
                        <a href="#"><u>zadaj nam o nie pytanie</u>.</span></a>
                    </div>
                </div>
            </div> -->

            <script>
                // Cennik wersja robocza:
                // Cena za metr kwadratowy szkła o grubości
                let prices = {
                    4: { Float: 250, Opti: 320 },
                    5: { Float: 270, Opti: 370 },
                    6: { Float: 300, Opti: 430 },
                    8: { Float: 350, Opti: 580 },
                    10: { Float: 550, Opti: 700 },
                    12: { Float: 800, Opti: 1200 },
                    16: { Float: 1800, Opti: 2250 }
                };

                // Cena za metr bierzący
                let siliconePrice = {
                    black: 10,
                    white: 13,
                    transparent: 20
                }

                let lengthElement = document.getElementById('length-input-field');
                let widthElement = document.getElementById('width-input-field');
                let heightElement = document.getElementById('height-input-field');
                let glassThicknessElement = document.getElementById('glass-thickness-select');
                let siliconeColorElement = document.getElementById('silicone-color-select');
                let glassTypeElement = document.getElementById('glass-type-select');

                let rearWall = document.getElementById('rear-wall');
                let leftWall = document.getElementById('left-wall');
                let middleWall = document.getElementById('middle-wall');
                let rightWall = document.getElementById('right-wall');
                let frontWall = document.getElementById('front-wall');

                let pricePlaceholder = document.getElementById('price-value');


                glassTypeElement.addEventListener('change', function (){
                    let selectedValue = this.value;
                    let glassSelectSection = document.querySelector('.calculator-section__glass-selection');

                    if(selectedValue == 'mix')
                        glassSelectSection.style.display =  'flex';
                    else 
                        glassSelectSection.style.display =  'none';
                }) ;

                let parameterInputs = document.querySelectorAll('.parameter-input');

                parameterInputs.forEach(function(input) {
                    input.addEventListener('change', function () {
                        if((lengthElement.value != null && widthElement.value != null && heightElement.value != null) && // <--- replace &&
                           (lengthElement.value != 0 && widthElement.value != 0 && heightElement.value != 0)) {

                            //  Surface area separately for float and optiwhite glass
                            let surfaceAreaMeters = {
                                Float: 0,
                                Opti: 0
                            };  

                            // Float = false, OptiWhite = true
                            let walls = {
                                rear: false,
                                left: false,
                                middle: false,
                                right: false,
                                front: false
                            };

                            surfaceAreaMeters = calculateSurfaceArea(surfaceAreaMeters, walls);

                            let price = calculatePrice(surfaceAreaMeters);

                            pricePlaceholder.innerHTML = Math.floor(price) + " PLN";

                            calculateVisualizationTankSize(walls);
                        }
                    });
                });

                // CALCULATING SURFACE AREA FOR FLOAT AND OPTIWHITE GLASS
                function calculateSurfaceArea(surfaceAreaMeters, walls){
                    
                    // Surface area calculate helpers
                    let rearNFrontWallAreaMeters = lengthElement.value * heightElement.value / 10000;
                    let leftNRightWallAreaMeters = widthElement.value * heightElement.value / 10000;
                    let middleWallAreaMeters = lengthElement.value * widthElement.value / 10000;

                    walls = checkGlassTypeSelection(walls);

                    // if wall is checked - true (optiwhite) then calculate surface area for optiwhite surface else for float surface
                    walls['rear'] ? surfaceAreaMeters['Opti'] += rearNFrontWallAreaMeters : surfaceAreaMeters['Float'] += rearNFrontWallAreaMeters;
                    walls['front'] ? surfaceAreaMeters['Opti'] += rearNFrontWallAreaMeters : surfaceAreaMeters['Float'] += rearNFrontWallAreaMeters;
                    walls['left'] ? surfaceAreaMeters['Opti'] += leftNRightWallAreaMeters: surfaceAreaMeters['Float'] += leftNRightWallAreaMeters;
                    walls['right'] ? surfaceAreaMeters['Opti'] += leftNRightWallAreaMeters: surfaceAreaMeters['Float'] += leftNRightWallAreaMeters;
                    walls['middle'] ? surfaceAreaMeters['Opti'] += middleWallAreaMeters: surfaceAreaMeters['Float'] += middleWallAreaMeters;

                    return surfaceAreaMeters;
                }

                // CALCULATING PRICE BASED ON SURFACE AREA, GLASS THICKNESS AND SILICONE RUNNING METERS😡
                function calculatePrice(surfaceAreaMeters){
                            
                    
                    let glassThickness = glassThicknessElement.value;
                    let siliconeLength = (2 * lengthElement.value + 2 * widthElement.value + 4 * heightElement.value) / 100;

                    let priceFloat = surfaceAreaMeters['Float'] * prices[glassThickness]['Float'];
                    let priceOpti = surfaceAreaMeters['Opti'] * prices[glassThickness]['Opti'];
                    let priceSilicone = siliconeLength * siliconePrice[siliconeColorElement.value];

                    // // DEBUG
                    // if(priceFloat != 0) console.log("Float [price]: " + priceFloat);
                    // if(priceOpti != 0) console.log("OptiWhite [price]: " + priceOpti);
                    // console.log("Silicone [price]: " + priceSilicone);

                    return priceFloat + priceOpti + priceSilicone;

                }

                function calculateVisualizationTankSize(walls){

                    walls = checkGlassTypeSelection(walls);

                    // Check for the largest number for values normalization 
                    let largestValue = 0;

                    // let tanAngle = Math.tan(26.57 * Math.PI/180);
                    // let cosAngle = Math.cos(26.57 * Math.PI/180);

                    largestValue = (+lengthElement.value > +widthElement.value ? 
                                   (+lengthElement.value > +heightElement.value ? +lengthElement.value : +heightElement.value) :
                                   (+widthElement.value > +heightElement.value ? +widthElement.value : +heightElement.value));

                    // largestValue = (+lengthElement.value > +widthElement.value ? 
                    //                (+lengthElement.value > +heightElement.value / cosAngle ? +lengthElement.value : +heightElement.value / cosAngle) :
                    //                (+widthElement.value > +heightElement.value / cosAngle ? +widthElement.value : +heightElement.value / cosAngle));
                    

                    // // DEBUG
                    // console.log('Largest value: ' + largestValue);

                    let lengthNormalized = lengthElement.value / largestValue;
                    let widthNormalized = widthElement.value / largestValue;
                    let heightNormalized = heightElement.value / largestValue;
                    
                    // // DEBUG
                    // console.log('lengthNormalized = ' + lengthNormalized + ', widthNormalized = ' + widthNormalized + ', heightNormalized = ' + heightNormalized);

                    let frontWallSvgPath = document.getElementById('frontWallSvgPath');
                    let leftWallSvgPath = document.getElementById('leftWallSvgPath');
                    let rightWallSvgPath = document.getElementById('rightWallSvgPath');
                    let rearWallSvgPath = document.getElementById('rearWallSvgPath');
                    let bottomWallSvgPath = document.getElementById('bottomWallSvgPath');

                    // let secondaryColor = '#ABE1ED';
                    // let accentColor = '#61FFE7';

                    let secondaryColor = '#93d2e0';
                    let accentColor = '#ABE1ED';

                    // Set wall color according to glass type selected
                    frontWallSvgPath.setAttribute('fill', walls['front'] ? accentColor : secondaryColor);
                    leftWallSvgPath.setAttribute('fill', walls['left'] ? accentColor : secondaryColor);
                    rightWallSvgPath.setAttribute('fill', walls['right'] ? accentColor : secondaryColor);
                    rearWallSvgPath.setAttribute('fill', walls['rear'] ? accentColor : secondaryColor);
                    bottomWallSvgPath.setAttribute('fill', walls['middle'] ? accentColor : secondaryColor);

                    // Drawing aquarium shape in svg
                    let tanAngle = Math.tan(26.57 * Math.PI/180);
                    let cosAngle = Math.cos(26.57 * Math.PI/180);
                    let horizontalDimension = lengthNormalized * cosAngle + widthNormalized * cosAngle;
                    // let verticalDimension = tanAngle * lengthNormalized + tanAngle * widthNormalized + heightNormalized;
                    let verticalDimension = tanAngle * lengthNormalized + tanAngle * widthNormalized + heightNormalized / cosAngle;
                    let mainDimension = horizontalDimension > verticalDimension ? horizontalDimension : verticalDimension;

                    let normalizedWallEdgeSizePx = 100/mainDimension;

                    let l = lengthNormalized * normalizedWallEdgeSizePx;
                    let w = widthNormalized * normalizedWallEdgeSizePx;
                    let b = cosAngle * l;
                    let d = cosAngle * w;
                    let a = tanAngle * b;
                    let c = tanAngle * d;
                    let h = heightNormalized * normalizedWallEdgeSizePx / cosAngle;
                    // let h = heightNormalized * normalizedWallEdgeSizePx;

                    // let b = lengthNormalized * normalizedWallEdgeSizePx;
                    // let d = widthNormalized * normalizedWallEdgeSizePx;
                    // let a = tanAngle * b;
                    // let c = tanAngle * d;
                    // // let h = heightNormalized * normalizedWallEdgeSizePx / cosAngle;
                    // let h = heightNormalized * normalizedWallEdgeSizePx;

                    let C = {
                        x: (100 - (b + d))/2,
                        y: 100 - c
                    }

                    let D = {
                        x: C.x + d,
                        y: C.y + c
                    }

                    let A = {
                        x: D.x + b,
                        y: D.y - a
                    }

                    let B = {
                        x: A.x - d,
                        y: A.y - c
                    }

                    let H = {
                        x: D.x,
                        y: D.y - h
                    }

                    let E = {
                        x: A.x,
                        y: A.y - h
                    }

                    let F = {
                        x: B.x,
                        y: B.y - h
                    }
                    let G = {
                        x: C.x,
                        y: C.y - h
                    }

                    // // DEBUG
                    // console.log('mainDimensions = ' + mainDimension);
                    // console.log('normalizedWallEdgeSizePx = ' + normalizedWallEdgeSizePx);
                    // console.log('a = ' + a);
                    // console.log('b = ' + b);
                    // console.log('c = ' + c);
                    // console.log('d = ' + d);
                    // console.log('h = ' + h);
                    // console.log(`C = [${C.x}; ${C.y}]`);
                    // console.log(`D = [${D.x}; ${D.y}]`);
                    // console.log(`A = [${A.x}; ${A.y}]`);
                    // console.log(`B = [${B.x}; ${B.y}]`);

                    // Set tank size (normalized to largest dimension)
                    frontWallSvgPath.setAttribute('d', `M${D.x} ${D.y} L${A.x} ${A.y} V${E.y} L${H.x} ${H.y} Z`);
                    leftWallSvgPath.setAttribute('d', `M${G.x} ${G.y} V${C.y} L${D.x} ${D.y} V${H.y} Z`);
                    rightWallSvgPath.setAttribute('d', `M${A.x} ${A.y} V${E.y} L${F.x} ${F.y} V${B.y} Z`);
                    rearWallSvgPath.setAttribute('d', `M${G.x} ${G.y} V${C.y} L${B.x} ${B.y} V${F.y} Z`);
                    bottomWallSvgPath.setAttribute('d', `M${C.x} ${C.y} L${D.x} ${D.y} L${A.x} ${A.y} L${B.x} ${B.y} Z`);

                }

                function checkGlassTypeSelection(walls) {

                    // if glass type option is mix then check which wall was checked for float and optiwhite glass 
                    if(glassTypeElement.value == 'mix') {
                        walls = {
                            rear: rearWall.checked,
                            left: leftWall.checked,
                            middle: middleWall.checked,
                            right: rightWall.checked,
                            front: frontWall.checked
                        };
                    }
                    // if glass type option is optiwhite then all the walls are checked for true (optiwhite)
                    else if (glassTypeElement.value == 'optiwhite') {
                        Object.keys(walls).forEach(wall => {
                            walls[wall] = true;
                        });
                    }
                    // if glass type option is float then all the walls are checked for false (float)
                    else if (glassTypeElement.value == 'float') {
                        Object.keys(walls).forEach(wall => {
                            walls[wall] = false;
                        });
                    }

                    return walls;
                }

                // let numberInputs = document.querySelectorAll('.number-input');

                // numberInputs.forEach(function(input) {
                //     input.addEventListener('change', function () {
                        
                //     });
                // });

            </script>


        <?php 
        } ?>

    <!-- <div class="page-content">

        <?php
        while(have_posts()){
            the_post(); ?>

            <div class="calculator-section">
                
            </div>
          
            <script>
                // Cennik wersja robocza:
                // Cena za metr kwadratowy szkła o grubości
                let prices = {
                    4: { Float: 250, Opti: 320 },
                    5: { Float: 270, Opti: 370 },
                    6: { Float: 300, Opti: 430 },
                    8: { Float: 350, Opti: 580 },
                    10: { Float: 550, Opti: 700 },
                    12: { Float: 800, Opti: 1200 },
                    16: { Float: 1800, Opti: 2250 }
                };

                // Cena za metr bierzący
                let siliconePrice = {
                    black: 10,
                    white: 13,
                    transparent: 20
                }

                let lengthElement = document.getElementById('length-input-field');
                let widthElement = document.getElementById('width-input-field');
                let heightElement = document.getElementById('height-input-field');
                let glassThicknessElement = document.getElementById('glass-thickness-select');
                let siliconeColorElement = document.getElementById('silicone-color-select');
                let glassTypeElement = document.getElementById('glass-type-select');

                let rearWall = document.getElementById('rear-wall');
                let leftWall = document.getElementById('left-wall');
                let middleWall = document.getElementById('middle-wall');
                let rightWall = document.getElementById('right-wall');
                let frontWall = document.getElementById('front-wall');

                let pricePlaceholder = document.getElementById('price-value');


                glassTypeElement.addEventListener('change', function (){
                    let selectedValue = this.value;
                    let glassSelectSection = document.querySelector('.glass-select-section');

                    if(selectedValue == 'mix')
                        glassSelectSection.style.display =  'flex';
                    else 
                        glassSelectSection.style.display =  'none';
                }) ;

                let parameterInputs = document.querySelectorAll('.parameter-input');

                parameterInputs.forEach(function(input) {
                    input.addEventListener('change', function () {
                        if((lengthElement.value != null && widthElement.value != null && heightElement.value != null) && // <--- replace &&
                           (lengthElement.value != 0 && widthElement.value != 0 && heightElement.value != 0)) {

                            //  Surface area separately for float and optiwhite glass
                            let surfaceAreaMeters = {
                                Float: 0,
                                Opti: 0
                            };  

                            // Float = false, OptiWhite = true
                            let walls = {
                                rear: false,
                                left: false,
                                middle: false,
                                right: false,
                                front: false
                            };

                            surfaceAreaMeters = calculateSurfaceArea(surfaceAreaMeters, walls);

                            let price = calculatePrice(surfaceAreaMeters);

                            pricePlaceholder.innerHTML = Math.floor(price) + " PLN";

                            calculateVisualizationTankSize(walls);
                        }
                    });
                });

                // CALCULATING SURFACE AREA FOR FLOAT AND OPTIWHITE GLASS
                function calculateSurfaceArea(surfaceAreaMeters, walls){
                    
                    // Surface area calculate helpers
                    let rearNFrontWallAreaMeters = lengthElement.value * heightElement.value / 10000;
                    let leftNRightWallAreaMeters = widthElement.value * heightElement.value / 10000;
                    let middleWallAreaMeters = lengthElement.value * widthElement.value / 10000;

                    walls = checkGlassTypeSelection(walls);

                    // if wall is checked - true (optiwhite) then calculate surface area for optiwhite surface else for float surface
                    walls['rear'] ? surfaceAreaMeters['Opti'] += rearNFrontWallAreaMeters : surfaceAreaMeters['Float'] += rearNFrontWallAreaMeters;
                    walls['front'] ? surfaceAreaMeters['Opti'] += rearNFrontWallAreaMeters : surfaceAreaMeters['Float'] += rearNFrontWallAreaMeters;
                    walls['left'] ? surfaceAreaMeters['Opti'] += leftNRightWallAreaMeters: surfaceAreaMeters['Float'] += leftNRightWallAreaMeters;
                    walls['right'] ? surfaceAreaMeters['Opti'] += leftNRightWallAreaMeters: surfaceAreaMeters['Float'] += leftNRightWallAreaMeters;
                    walls['middle'] ? surfaceAreaMeters['Opti'] += middleWallAreaMeters: surfaceAreaMeters['Float'] += middleWallAreaMeters;

                    return surfaceAreaMeters;
                }

                // CALCULATING PRICE BASED ON SURFACE AREA, GLASS THICKNESS AND SILICONE RUNNING METERS😡
                function calculatePrice(surfaceAreaMeters){
                            
                    
                    let glassThickness = glassThicknessElement.value;
                    let siliconeLength = (2 * lengthElement.value + 2 * widthElement.value + 4 * heightElement.value) / 100;

                    let priceFloat = surfaceAreaMeters['Float'] * prices[glassThickness]['Float'];
                    let priceOpti = surfaceAreaMeters['Opti'] * prices[glassThickness]['Opti'];
                    let priceSilicone = siliconeLength * siliconePrice[siliconeColorElement.value];

                    // // DEBUG
                    // if(priceFloat != 0) console.log("Float [price]: " + priceFloat);
                    // if(priceOpti != 0) console.log("OptiWhite [price]: " + priceOpti);
                    // console.log("Silicone [price]: " + priceSilicone);

                    return priceFloat + priceOpti + priceSilicone;

                }

                function calculateVisualizationTankSize(walls){

                    walls = checkGlassTypeSelection(walls);

                    // Check for the largest number for values normalization 
                    let largestValue = 0;

                    // let tanAngle = Math.tan(26.57 * Math.PI/180);
                    // let cosAngle = Math.cos(26.57 * Math.PI/180);

                    largestValue = (+lengthElement.value > +widthElement.value ? 
                                   (+lengthElement.value > +heightElement.value ? +lengthElement.value : +heightElement.value) :
                                   (+widthElement.value > +heightElement.value ? +widthElement.value : +heightElement.value));

                    // largestValue = (+lengthElement.value > +widthElement.value ? 
                    //                (+lengthElement.value > +heightElement.value / cosAngle ? +lengthElement.value : +heightElement.value / cosAngle) :
                    //                (+widthElement.value > +heightElement.value / cosAngle ? +widthElement.value : +heightElement.value / cosAngle));
                    

                    // // DEBUG
                    // console.log('Largest value: ' + largestValue);

                    let lengthNormalized = lengthElement.value / largestValue;
                    let widthNormalized = widthElement.value / largestValue;
                    let heightNormalized = heightElement.value / largestValue;
                    
                    // // DEBUG
                    // console.log('lengthNormalized = ' + lengthNormalized + ', widthNormalized = ' + widthNormalized + ', heightNormalized = ' + heightNormalized);

                    let frontWallSvgPath = document.getElementById('frontWallSvgPath');
                    let leftWallSvgPath = document.getElementById('leftWallSvgPath');
                    let rightWallSvgPath = document.getElementById('rightWallSvgPath');
                    let rearWallSvgPath = document.getElementById('rearWallSvgPath');
                    let bottomWallSvgPath = document.getElementById('bottomWallSvgPath');

                    let secondaryColor = '#ABE1ED';
                    let accentColor = '#61FFE7';

                    // Set wall color according to glass type selected
                    frontWallSvgPath.setAttribute('fill', walls['front'] ? accentColor : secondaryColor);
                    leftWallSvgPath.setAttribute('fill', walls['left'] ? accentColor : secondaryColor);
                    rightWallSvgPath.setAttribute('fill', walls['right'] ? accentColor : secondaryColor);
                    rearWallSvgPath.setAttribute('fill', walls['rear'] ? accentColor : secondaryColor);
                    bottomWallSvgPath.setAttribute('fill', walls['middle'] ? accentColor : secondaryColor);

                    // Drawing aquarium shape in svg
                    let tanAngle = Math.tan(26.57 * Math.PI/180);
                    let cosAngle = Math.cos(26.57 * Math.PI/180);
                    let horizontalDimension = lengthNormalized * cosAngle + widthNormalized * cosAngle;
                    // let verticalDimension = tanAngle * lengthNormalized + tanAngle * widthNormalized + heightNormalized;
                    let verticalDimension = tanAngle * lengthNormalized + tanAngle * widthNormalized + heightNormalized / cosAngle;
                    let mainDimension = horizontalDimension > verticalDimension ? horizontalDimension : verticalDimension;

                    let normalizedWallEdgeSizePx = 100/mainDimension;

                    let l = lengthNormalized * normalizedWallEdgeSizePx;
                    let w = widthNormalized * normalizedWallEdgeSizePx;
                    let b = cosAngle * l;
                    let d = cosAngle * w;
                    let a = tanAngle * b;
                    let c = tanAngle * d;
                    let h = heightNormalized * normalizedWallEdgeSizePx / cosAngle;
                    // let h = heightNormalized * normalizedWallEdgeSizePx;

                    // let b = lengthNormalized * normalizedWallEdgeSizePx;
                    // let d = widthNormalized * normalizedWallEdgeSizePx;
                    // let a = tanAngle * b;
                    // let c = tanAngle * d;
                    // // let h = heightNormalized * normalizedWallEdgeSizePx / cosAngle;
                    // let h = heightNormalized * normalizedWallEdgeSizePx;

                    let C = {
                        x: (100 - (b + d))/2,
                        y: 100 - c
                    }

                    let D = {
                        x: C.x + d,
                        y: C.y + c
                    }

                    let A = {
                        x: D.x + b,
                        y: D.y - a
                    }

                    let B = {
                        x: A.x - d,
                        y: A.y - c
                    }

                    let H = {
                        x: D.x,
                        y: D.y - h
                    }

                    let E = {
                        x: A.x,
                        y: A.y - h
                    }

                    let F = {
                        x: B.x,
                        y: B.y - h
                    }
                    let G = {
                        x: C.x,
                        y: C.y - h
                    }

                    // // DEBUG
                    // console.log('mainDimensions = ' + mainDimension);
                    // console.log('normalizedWallEdgeSizePx = ' + normalizedWallEdgeSizePx);
                    // console.log('a = ' + a);
                    // console.log('b = ' + b);
                    // console.log('c = ' + c);
                    // console.log('d = ' + d);
                    // console.log('h = ' + h);
                    // console.log(`C = [${C.x}; ${C.y}]`);
                    // console.log(`D = [${D.x}; ${D.y}]`);
                    // console.log(`A = [${A.x}; ${A.y}]`);
                    // console.log(`B = [${B.x}; ${B.y}]`);

                    // Set tank size (normalized to largest dimension)
                    frontWallSvgPath.setAttribute('d', `M${D.x} ${D.y} L${A.x} ${A.y} V${E.y} L${H.x} ${H.y} Z`);
                    leftWallSvgPath.setAttribute('d', `M${G.x} ${G.y} V${C.y} L${D.x} ${D.y} V${H.y} Z`);
                    rightWallSvgPath.setAttribute('d', `M${A.x} ${A.y} V${E.y} L${F.x} ${F.y} V${B.y} Z`);
                    rearWallSvgPath.setAttribute('d', `M${G.x} ${G.y} V${C.y} L${B.x} ${B.y} V${F.y} Z`);
                    bottomWallSvgPath.setAttribute('d', `M${C.x} ${C.y} L${D.x} ${D.y} L${A.x} ${A.y} L${B.x} ${B.y} Z`);

                }

                function checkGlassTypeSelection(walls) {

                    // if glass type option is mix then check which wall was checked for float and optiwhite glass 
                    if(glassTypeElement.value == 'mix') {
                        walls = {
                            rear: rearWall.checked,
                            left: leftWall.checked,
                            middle: middleWall.checked,
                            right: rightWall.checked,
                            front: frontWall.checked
                        };
                    }
                    // if glass type option is optiwhite then all the walls are checked for true (optiwhite)
                    else if (glassTypeElement.value == 'optiwhite') {
                        Object.keys(walls).forEach(wall => {
                            walls[wall] = true;
                        });
                    }
                    // if glass type option is float then all the walls are checked for false (float)
                    else if (glassTypeElement.value == 'float') {
                        Object.keys(walls).forEach(wall => {
                            walls[wall] = false;
                        });
                    }

                    return walls;
                }

                // let numberInputs = document.querySelectorAll('.number-input');

                // numberInputs.forEach(function(input) {
                //     input.addEventListener('change', function () {
                        
                //     });
                // });

            </script>

        <?php } ?>
    </div> -->
    
    <?php
    get_footer();
?>


<!--
    // // CALCULATING SURFACE AREA FOR FLOAT AND OPTIWHITE GLASS

    // // Float = false, OptiWhite = true
    // let walls = {
    //     rear: false,
    //     left: false,
    //     middle: false,
    //     right: false,
    //     front: false
    // };

    // //  Surface area separately for float and optiwhite glass
    // let surfaceAreaMeters = {
    //     Float: 0,
    //     Opti: 0
    // };  

    // // Surface area calculate helpers
    // let rearNFrontWallAreaMeters = lengthElement.value * heightElement.value / 10000;
    // let leftNRightWallAreaMeters = widthElement.value * heightElement.value / 10000;
    // let middleWallAreaMeters = lengthElement.value * widthElement.value / 10000;

    // // if glass type option is mix then check which wall was checked for float and optiwhite glass 
    // if(glassTypeElement.value == 'mix') {
    //     walls = {
    //         rear: rearWall.checked,
    //         left: leftWall.checked,
    //         middle: middleWall.checked,
    //         right: rightWall.checked,
    //         front: frontWall.checked
    //     };
    // }
    // // if glass type option is optiwhite then all the walls are checked for true (optiwhite)
    // else if (glassTypeElement.value == 'optiwhite') {
    //     Object.keys(walls).forEach(wall => {
    //         walls[wall] = true;
    //     });
    // }
    // // if glass type option is float then all the walls are checked for false (float)
    // else if (glassTypeElement.value == 'float') {
    //     Object.keys(walls).forEach(wall => {
    //         walls[wall] = false;
    //     });
    // }

    // // if wall is checked - true (optiwhite) then calculate surface area for optiwhite surface else for float surface
    // walls['rear'] ? surfaceAreaMeters['Opti'] += rearNFrontWallAreaMeters : surfaceAreaMeters['Float'] += rearNFrontWallAreaMeters;
    // walls['front'] ? surfaceAreaMeters['Opti'] += rearNFrontWallAreaMeters : surfaceAreaMeters['Float'] += rearNFrontWallAreaMeters;
    // walls['left'] ? surfaceAreaMeters['Opti'] += leftNRightWallAreaMeters: surfaceAreaMeters['Float'] += leftNRightWallAreaMeters;
    // walls['right'] ? surfaceAreaMeters['Opti'] += leftNRightWallAreaMeters: surfaceAreaMeters['Float'] += leftNRightWallAreaMeters;
    // walls['middle'] ? surfaceAreaMeters['Opti'] += middleWallAreaMeters: surfaceAreaMeters['Float'] += middleWallAreaMeters;


    // // CALCULATING PRICE BASED ON SURFACE AREA, GLASS THICKNESS AND SILICONE RUNNING METERS

    // let price;
    // let glassThickness = glassThicknessElement.value;
    // let siliconeLength = (2 * lengthElement.value + 2 * widthElement.value + 4 * heightElement.value) / 100;

    // let priceFloat = surfaceAreaMeters['Float'] * prices[glassThickness]['Float'];
    // let priceOpti = surfaceAreaMeters['Opti'] * prices[glassThickness]['Opti'];
    // let priceSilicone = siliconeLength * siliconePrice[siliconeColorElement.value];

    // if(priceFloat != 0) console.log("Float [price]: " + priceFloat);
    // if(priceOpti != 0) console.log("OptiWhite [price]: " + priceOpti);
    // console.log("Silicone [price]: " + priceSilicone);

    // price = priceFloat + priceOpti + priceSilicone;

    pricePlaceholder.innerHTML = Math.floor(price) + " PLN";
-->