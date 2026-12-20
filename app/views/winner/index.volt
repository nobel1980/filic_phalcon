<main class="main-content">
    <div class ="container margin-top">
        <div id= "left-content" class="col-md-9">
            <div class="row">
                <div class="col-md-12">
                    <div class="container">
                        <h2 class="right-line pull-left">Fareast Star</h2>
                    </div>
                    <hr class="colorgraph">
                </div>
            </div>
            <div class="row">
                <div class="col-md-4">
                    <section class="product">
                        <a href="winner/details/1">
                            <div class="panel panel-filic ">
                                <div id="children" class="panel-body popular-product">
                                    <div class="thumbnail">
                                        {{ image("files/common/hajj-award.jpg", "alt": "Hajj Award", "class" : "alignleft imageborder") }}
                                    </div>
                                    <h4 class="text-center">Hajj Award</h4>
                                </div>
                            </div>
                        </a>
                    </section>
                </div>
                <div class="col-md-4">
                    <section class="product">
                        <a href="winner/details/2">
                            <div class="panel panel-filic">
                                <div id="children" class="panel-body popular-product">
                                    <div class="thumbnail">
                                        {{ image("files/common/foreign-tour.jpg", "alt": "Foraign Tour Award", "class" : "alignleft imageborder") }}
                                    </div>
                                    <h4 class="text-center">Foreign Tour</h4>
                                </div>
                            </div>
                        </a>
                    </section>
                </div>
                <div class="col-md-4">
                    <section class="product">
                        <a href="winner/details/3">
                            <div class="panel panel-filic ">
                                <div id="children" class="panel-body popular-product">
                                    <div class="thumbnail">
                                        {{ image("files/common/cox's-bazar-tour.jpg", "alt": "Top Ten Business Award", "class" : "alignleft imageborder") }}
                                    </div>
                                    <h4 class="text-center">Cox'sbazar  Tour</h4>
                                </div>
                            </div>
                        </a>
                    </section>
                </div>
                <div class="col-md-4">
                    <section class="product">
                        <a href="winner/details/4">
                            <div class="panel panel-filic ">
                                <div id="children" class="panel-body popular-product">
                                    <div class="thumbnail">
                                        {{ image("files/common/foreign-training.jpg", "alt": "Foraign Training Award", "class" : "alignleft imageborder") }}
                                    </div>
                                    <h4 class="text-center">Foreign Training</h4>
                                </div>
                            </div>
                        </a>
                    </section>
                </div>
                <div class="col-md-4">
                    <section class="product">
                        <a href="winner/details/5">
                            <div class="panel panel-filic ">
                                <div id="children" class="panel-body popular-product">
                                    <div class="thumbnail">
                                        {{ image("files/common/top-ten.jpg", "alt": "Top Ten Business Award", "class" : "alignleft imageborder") }}
                                    </div>
                                    <h4 class="text-center">Top Ten Business Award</h4>
                                </div>
                            </div>
                        </a>
                    </section>
                </div>
                <div class="col-md-4">
                    <section class="product">
                        <a href="winner/details/6">
                            <div class="panel panel-filic ">
                                <div id="children" class="panel-body popular-product">
                                    <div class="thumbnail">
                                        {{ image("files/common/others.jpg", "alt": "Others", "class" : "alignleft imageborder") }}
                                    </div>
                                    <h4 class="text-center">Others</h4>
                                </div>
                            </div>
                        </a>
                    </section>
                </div>
            </div>
        </div>
        <div id= "right-content" class="col-md-3 col-xs-12">
            {{ partial("layouts/partial/financialSidebar") }}
        </div><!-- End right content -->
    </div>
</main>

<style>
    h1,h2, h3, h4 {color: #01984d;}
    p {margin: 0 0 5px;}
    .product .panel {border-radius: 0px;}
    .product .panel-body{padding: 0px;}
    .product .thumbnail {padding: 0px;}
    .product a {text-decoration: none;}
    .product a h3:hover {color: #03C03C;}
    .product .panel-filic {border-color: #B3FFCC;}
</style>