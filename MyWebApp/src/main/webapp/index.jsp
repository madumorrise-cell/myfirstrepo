
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Glow & Go Hair Salon</title>

<style>
@import url('https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;600;700;800&family=Playfair+Display:wght@700;800&display=swap');

* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: 'DM Sans', sans-serif;
  background: #fffaf5;
  color: #27213d;
}

header {
  padding: 20px 7%;
  background: white;
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: 0 3px 15px #00000010;
}

.logo {
  font-size: 27px;
  font-weight: 800;
}

.logo span {
  color: #ff5da2;
}

nav a {
  text-decoration: none;
  color: #27213d;
  margin: 12px;
  font-weight: 700;
}

button {
  border: none;
  border-radius: 30px;
  padding: 14px 23px;
  background: linear-gradient(100deg,#ff5da2,#ff9d4d);
  color: white;
  font-weight: bold;
  cursor: pointer;
}

.hero {
  min-height: 540px;
  padding: 65px 7%;
  display: grid;
  grid-template-columns: 1fr 1fr;
  align-items: center;
  gap: 30px;
  background: linear-gradient(120deg,#fff0f7,#f1eaff,#fff5e9);
}

.hero h1 {
  font-family: 'Playfair Display',serif;
  font-size: clamp(48px,7vw,85px);
  line-height: 1.05;
  margin: 20px 0;
}

.hero h1 span {
  color: #ff5da2;
}

.hero p {
  font-size: 18px;
  line-height: 1.7;
  color: #746b80;
}

.hero img {
  width: 100%;
  max-height: 420px;
  object-fit: cover;
  border-radius: 45% 45% 25px 25px;
  box-shadow: 0 15px 35px #ff5da244;
  animation: float 4s ease-in-out infinite;
}

@keyframes float {
  50% { transform: translateY(-12px); }
}

section {
  padding: 70px 7%;
}

.heading {
  text-align: center;
  margin-bottom: 40px;
}

.heading h2 {
  font: 800 42px 'Playfair Display',serif;
  margin: 12px;
}

.heading p {
  color: #766d80;
}

.services, .gallery {
  display: grid;
  grid-template-columns: repeat(3,1fr);
  gap: 22px;
}

.card {
  background: white;
  border-radius: 25px;
  overflow: hidden;
  box-shadow: 0 10px 25px #00000010;
  transition: .3s;
}

.card:hover {
  transform: translateY(-8px);
}

.card img {
  width: 100%;
  height: 240px;
  object-fit: cover;
}

.card-content {
  padding: 22px;
}

.card-content h3 {
  margin-bottom: 10px;
}

.card-content p {
  color: #766d80;
  line-height: 1.5;
  margin-bottom: 12px;
}

.price {
  color: #ff5da2;
  font-weight: 800;
}

.gallery-section {
  background: #f5efff;
}

.booking {
  background: linear-gradient(120deg,#ffeaf3,#eeeaff);
}

.booking form {
  background: white;
  max-width: 650px;
  margin: auto;
  padding: 35px;
  border-radius: 25px;
  box-shadow: 0 10px 30px #00000010;
}

input, select, textarea {
  width: 100%;
  padding: 14px;
  margin: 10px 0 18px;
  border: 1px solid #e5dce9;
  border-radius: 12px;
  font: inherit;
}

label {
  font-weight: bold;
}

.booking button {
  width: 100%;
}

#message {
  margin-top: 15px;
  color: #23845f;
  font-weight: bold;
}

footer {
  background: #27213d;
  color: white;
  text-align: center;
  padding: 30px;
}

@media(max-width:750px) {
  .hero {
    grid-template-columns: 1fr;
  }

  .services, .gallery {
    grid-template-columns: 1fr;
  }

  nav {
    display: none;
  }
}
</style>
</head>

<body>

<header>
  <div class="logo">Glow<span>&</span>Go.</div>
  <nav>
    <a href="#home">Home</a>
    <a href="#services">Services</a>
    <a href="#gallery">Hairstyles</a>
    <a href="#booking">Booking</a>
  </nav>
  <button onclick="location.href='#booking'">Book Now</button>
</header>

<!-- HERO -->
<section class="hero" id="home">
  <div>
    <h1>Good Hair.<br><span>Great Mood.</span></h1>
    <p>
      Welcome to Glow & Go Hair Salon!
      Discover beautiful hairstyles, amazing colors
      and professional hair treatments.
      Your beauty deserves the best!
    </p>
    <br>
    <button onclick="location.href='#booking'">
      Book Your Appointment ✨
    </button>
  </div>

  <img
    src="https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=900"
    alt="Beautiful salon model">
</section>

<!-- SERVICES -->
<section id="services">
  <div class="heading">
    <h2>Our Beauty Services</h2>
    <p>Give your hair the love it deserves!</p>
  </div>

  <div class="services">

    <div class="card">
      <img src="https://images.unsplash.com/photo-1560869713-7d0a29430803?w=700" alt="Haircut">
      <div class="card-content">
        <h3>Haircuts & Styling</h3>
        <p>Beautiful cuts and professional styling.</p>
        <div class="price">From $35</div>
      </div>
    </div>

    <div class="card">
      <img src="https://images.unsplash.com/photo-1519699047748-de8e457a634e?w=700" alt="Hair coloring">
      <div class="card-content">
        <h3>Hair Coloring</h3>
        <p>Beautiful colors and stunning highlights.</p>
        <div class="price">From $75</div>
      </div>
    </div>

    <div class="card">
      <img src="https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=700" alt="Hair treatment">
      <div class="card-content">
        <h3>Hair Treatment</h3>
        <p>Deep conditioning for shiny, healthy hair.</p>
        <div class="price">From $25</div>
      </div>
    </div>

  </div>
</section>

<!-- HAIRSTYLE GALLERY -->
<section class="gallery-section" id="gallery">
  <div class="heading">
    <h2>Hair Inspiration</h2>
    <p>Find your next beautiful look!</p>
  </div>

  <div class="gallery">

    <div class="card">
      <img src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=700" alt="Beautiful hairstyle">
      <div class="card-content">
        <h3>Elegant Look</h3>
        <p>Classy and beautiful hairstyles.</p>
      </div>
    </div>

    <div class="card">
      <img src="https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?w=700" alt="Fashion hairstyle">
      <div class="card-content">
        <h3>Modern Beauty</h3>
        <p>Fresh, fashionable and stunning.</p>
      </div>
    </div>

    <div class="card">
      <img src="https://images.unsplash.com/photo-1524250502761-1ac6f2e30d43?w=700" alt="Curly hairstyle">
      <div class="card-content">
        <h3>Natural Beauty</h3>
        <p>Beautiful texture and natural styles.</p>
      </div>
    </div>

  </div>
</section>

<!-- BOOKING -->
<section class="booking" id="booking">
  <div class="heading">
    <h2>Book Your Appointment</h2>
    <p>Let's make your hair dreams come true!</p>
  </div>

  <form id="bookingForm">

    <label>Your Name</label>
    <input type="text" id="name" placeholder="Enter your name" required>

    <label>Phone Number</label>
    <input type="tel" id="phone" placeholder="Enter phone number" required>

    <label>Select Service</label>
    <select id="service">
      <option>Haircuts & Styling</option>
      <option>Hair Coloring</option>
      <option>Hair Treatment</option>
    </select>

    <label>Appointment Date</label>
    <input type="date" id="date" required>

    <label>Additional Information</label>
    <textarea id="notes" placeholder="Tell us what hairstyle you want"></textarea>

    <button type="submit">Request Appointment 💖</button>

    <div id="message"></div>
  </form>
</section>

<footer>
  <h2>Glow & Go Hair Salon 💇‍♀️</h2>
  <p>Beauty, confidence and gorgeous hair!</p>
  <p>© 2026 Glow & Go. All rights reserved.</p>
</footer>

<script>
document.getElementById("bookingForm")
.addEventListener("submit", function(e) {

  e.preventDefault();

  const name = document.getElementById("name").value;
  const service = document.getElementById("service").value;
  const date = document.getElementById("date").value;

  document.getElementById("message").innerHTML =
    "Thank you, " + name +
    "! Your request for " + service +
    " on " + date +
    " has been received in this demo.";

  this.reset();
});
</script>

</body>
</html>
