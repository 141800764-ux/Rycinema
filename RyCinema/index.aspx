<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="RyCinema.index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .game-card {
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .game-card:hover {
            transform: scale(1.03);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
        }

        .card-title {
            font-weight: 600;
        }

        .card-img-top {
            width: 100%;
            height: 220px;
            object-fit: cover;
            border-top-left-radius: 0.5rem;
            border-top-right-radius: 0.5rem;
        }

        .card-body {
            min-height: 140px;
        }

        body {
            background-color: deepskyblue;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <h2 class="text-center mb-4 fw-bold text-white">All Your Movies</h2>

        <div class="row g-4">

            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=1" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/lilo&StitchMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">Lilo & Stitch</h5>
                            <p class="card-text">Ohana means family, "I like fluffy," and "Stitch not bad"</p>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=2" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/JurassicWorldRebirthMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">Jurassic World -Rebirth</h5>
                            <p class="card-text">We act like we're alone here but we're not. We're part of a fragile system made up of all living things.</p>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=3" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/HowtoTrainYourDragonLiveActionMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">How to Train Your Dragon: Live Action</h5>
                            <p class="card-text">Faithful adaptation of the animated classic, following Viking teenager Hiccup on the Isle of Berk who befriends a rare Night Fury dragon named Toothless.</p>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=4" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/TheFantasticFourFirstStepsMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">The Fantastic Four: First Steps</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=5" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/SmurfsMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">Smurfs</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=6" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/NewSuperMan.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">Superman</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=7" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/LuckyFishMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">Lucky Fish</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=8" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/AndreRieuMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">André Rieu’s 2025 Maastricht Concert: Waltz The Night Away!</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=9" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/MissionImpossibleMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">Mission: Impossible - The Final Reckoning</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=10" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/TheFantasticFourFirstStepsMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">The Fantastic Four: First Steps</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=11" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/DhadakMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">Dhadak 2</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=12" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/TheNakedGunMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">The Naked Gun</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=13" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/FreakierFridayMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">Freakier Friday</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=14" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/KamaSutraMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">Kama Sutra Re-Loaded: Live Comedy Show</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=15" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/FourLettersofLoveMovie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">Four Letters of Love</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-12 col-md-3">
                <a href="ProductDetails.aspx?id=16" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm game-card">
                        <img src="images/F1Movie.jpg" class="card-img-top" />
                        <div class="card-body text-center">
                            <h5 class="card-title">F1</h5>
                            <p class="card-text">On a 1960s-inspired retro-futuristic Earth, the Fantastic Four must protect their world from the planet-devouring cosmic being Galactus and his herald, the Silver Surfer.</p>
                        </div>
                    </div>
                </a>
            </div>
            

        </div>
    </div>
</asp:Content>
