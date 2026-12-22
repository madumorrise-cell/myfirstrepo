
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>HeartMatch - Dating App</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #fff0f4;
    color: #333;
}

header {
    background: linear-gradient(135deg, #ff416c, #ff4b2b);
    color: white;
    padding: 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 25px;
    font-weight: bold;
}

nav a {
    color: white;
    text-decoration: none;
    margin-left: 15px;
}

.container {
    max-width: 450px;
    margin: 35px auto;
    padding: 20px;
}

h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #ff416c;
}

.profile {
    background: white;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 5px 20px #0002;
}

.profile img {
    width: 100%;
    height: 350px;
    object-fit: cover;
}

.details {
    padding: 20px;
}

.details h3 {
    font-size: 25px;
    margin-bottom: 8px;
}

.details p {
    color: #777;
    margin-bottom: 10px;
}

.buttons {
    display: flex;
    justify-content: center;
    gap: 25px;
    padding: 20px;
}

button {
    border: none;
    border-radius: 50px;
    padding: 15px 25px;
    font-size: 18px;
    cursor: pointer;
    color: white;
}

.dislike {
    background: #777;
}

.like {
    background: #ff416c;
}

button:hover {
    opacity: 0.8;
}

.message {
    text-align: center;
    color: #ff416c;
    font-weight: bold;
    margin-top: 15px;
    min-height: 24px;
}

.matches {
    background: white;
    margin-top: 25px;
    padding: 20px;
    border-radius: 15px;
}

.matches h3 {
    color: #ff416c;
    margin-bottom: 10px;
}

footer {
    text-align: center;
    padding: 20px;
    color: #888;
}
</style>
</head>

<body>

<header>
    <div class="logo">❤️ HeartMatch</div>
    <nav>
        <a href="#">Home</a>
        <a href="#matches">Matches</a>
    </nav>
</header>

<div class="container">

    <h2>Find Your Perfect Match ❤️</h2>

    <div class="profile">
        <img id="profileImage"
        src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600"
        alt="Dating profile">

        <div class="details">
            <h3 id="profileName">Sophia, 24</h3>
            <p id="profileLocation">📍 New York, USA</p>
            <p id="profileBio">
                Love traveling, music, coffee and beautiful sunsets.
            </p>
        </div>

        <div class="buttons">
            <button class="dislike" onclick="swipe(false)">✕</button>
            <button class="like" onclick="swipe(true)">❤️ Like</button>
        </div>
    </div>

    <div class="message" id="message"></div>

    <div class="matches" id="matches">
        <h3>❤️ Your Matches</h3>
        <div id="matchList">
            No matches yet. Start liking profiles!
        </div>
    </div>

</div>

<footer>
    © 2026 HeartMatch Dating App
</footer>

<script>

const profiles = [
    {
        name: "Sophia, 24",
        location: "New York, USA",
        bio: "Love traveling, music, coffee and beautiful sunsets.",
        image: "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600"
    },
    {
        name: "Emma, 26",
        location: "Los Angeles, USA",
        bio: "Adventure lover, foodie and movie enthusiast.",
        image: "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=600"
    },
    {
        name: "Olivia, 25",
        location: "Chicago, USA",
        bio: "Enjoying life, photography and weekend trips.",
        image: "https://images.unsplash.com/photo-1529139574466-a303027c1d8b?w=600"
    },
    {
        name: "Ava, 27",
        location: "Miami, USA",
        bio: "Beach lover, fitness fan and coffee addict.",
        image: "https://images.unsplash.com/photo-1517841905240-472988babdf9?w=600"
    }
];

let currentProfile = 0;
let matches = [];

function showProfile() {
    if (currentProfile >= profiles.length) {
        document.querySelector(".profile").innerHTML =
        "<h2 style='padding:50px'>No more profiles! ❤️</h2>";
        return;
    }

    const p = profiles[currentProfile];

    document.getElementById("profileName").textContent = p.name;
    document.getElementById("profileLocation").textContent = "📍 " + p.location;
    document.getElementById("profileBio").textContent = p.bio;
    document.getElementById("profileImage").src = p.image;
}

function swipe(liked) {
    const p = profiles[currentProfile];

    if (liked) {
        matches.push(p);
        document.getElementById("message").textContent =
            "❤️ You liked " + p.name + "!";
        updateMatches();
    } else {
        document.getElementById("message").textContent =
            "Profile skipped!";
    }

    currentProfile++;

    setTimeout(() => {
        document.getElementById("message").textContent = "";
        showProfile();
    }, 700);
}

function updateMatches() {
    const list = document.getElementById("matchList");

    list.innerHTML = "";

    matches.forEach(person => {
        const item = document.createElement("p");
        item.textContent = "❤️ " + person.name;
        item.style.padding = "8px";
        list.appendChild(item);
    });
}

</script>

</body>
</html>
