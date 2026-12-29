DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;
\c universe

CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  galaxy_type VARCHAR(50) NOT NULL,
  distance_from_earth NUMERIC(12, 2) NOT NULL,
  age_in_millions_of_years INT NOT NULL,
  has_life BOOLEAN NOT NULL DEFAULT FALSE,
  is_spherical BOOLEAN NOT NULL DEFAULT FALSE,
  description TEXT
);

CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
  age_in_millions_of_years INT NOT NULL,
  mass_solar INT NOT NULL,
  distance_from_earth NUMERIC(12, 2) NOT NULL,
  is_spherical BOOLEAN NOT NULL DEFAULT TRUE,
  has_life BOOLEAN NOT NULL DEFAULT FALSE,
  description TEXT
);

CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  star_id INT NOT NULL REFERENCES star(star_id),
  planet_type VARCHAR(50) NOT NULL,
  radius_km INT NOT NULL,
  orbital_period_days INT NOT NULL,
  distance_from_earth NUMERIC(12, 4) NOT NULL,
  has_life BOOLEAN NOT NULL DEFAULT FALSE,
  is_spherical BOOLEAN NOT NULL DEFAULT TRUE,
  description TEXT
);

CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  planet_id INT NOT NULL REFERENCES planet(planet_id),
  diameter_km INT NOT NULL,
  orbital_days INT NOT NULL,
  distance_from_planet NUMERIC(12, 2) NOT NULL,
  is_spherical BOOLEAN NOT NULL DEFAULT TRUE,
  has_life BOOLEAN NOT NULL DEFAULT FALSE,
  description TEXT
);

CREATE TABLE asteroid_belt (
  asteroid_belt_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
  estimated_objects INT NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  description TEXT
);

INSERT INTO galaxy (name, galaxy_type, distance_from_earth, age_in_millions_of_years, has_life, is_spherical, description) VALUES
  ('Milky Way', 'Spiral', 0.00, 13600, TRUE, FALSE, 'Our home galaxy'),
  ('Andromeda', 'Spiral', 2537000.00, 10000, FALSE, FALSE, 'Nearest major spiral galaxy'),
  ('Triangulum', 'Spiral', 3000000.00, 12000, FALSE, FALSE, 'Third-largest Local Group member'),
  ('Sombrero', 'Elliptical', 29350000.00, 13250, FALSE, TRUE, 'Bright nucleus and dust lane'),
  ('Whirlpool', 'Spiral', 23000000.00, 400, FALSE, FALSE, 'Interacting grand-design spiral'),
  ('Messier 87', 'Elliptical', 53500000.00, 13000, FALSE, TRUE, 'Supergiant elliptical galaxy');

INSERT INTO star (name, galaxy_id, age_in_millions_of_years, mass_solar, distance_from_earth, is_spherical, has_life, description) VALUES
  ('Sun', 1, 4600, 1, 0.00, TRUE, FALSE, 'G-type main-sequence star'),
  ('Sirius', 1, 242, 2, 8.60, TRUE, FALSE, 'Brightest star in night sky'),
  ('Betelgeuse', 1, 10, 20, 642.50, TRUE, FALSE, 'Red supergiant in Orion'),
  ('Alpheratz', 2, 60, 4, 97.00, TRUE, FALSE, 'Brightest star in Andromeda'),
  ('Mirach', 2, 4000, 3, 199.00, TRUE, FALSE, 'Red giant in Andromeda'),
  ('M33-X7', 3, 5, 70, 3000000.00, TRUE, FALSE, 'Massive star in Triangulum');

INSERT INTO planet (name, star_id, planet_type, radius_km, orbital_period_days, distance_from_earth, has_life, is_spherical, description) VALUES
  ('Mercury', 1, 'Terrestrial', 2440, 88, 0.0000, FALSE, TRUE, 'Innermost rocky planet'),
  ('Venus', 1, 'Terrestrial', 6052, 225, 0.0000, FALSE, TRUE, 'Thick CO2 atmosphere'),
  ('Earth', 1, 'Terrestrial', 6371, 365, 0.0000, TRUE, TRUE, 'Home world'),
  ('Mars', 1, 'Terrestrial', 3390, 687, 0.0000, FALSE, TRUE, 'Red planet'),
  ('Jupiter', 1, 'Gas Giant', 69911, 4333, 0.0000, FALSE, TRUE, 'Largest planet in Solar System'),
  ('Saturn', 1, 'Gas Giant', 58232, 10759, 0.0000, FALSE, TRUE, 'Prominent ring system'),
  ('Uranus', 1, 'Ice Giant', 25362, 30687, 0.0000, FALSE, TRUE, 'Tilted ice giant'),
  ('Neptune', 1, 'Ice Giant', 24622, 60190, 0.0000, FALSE, TRUE, 'Outermost Solar System planet'),
  ('Sirius-b1', 2, 'Exoplanet', 7100, 410, 8.6000, FALSE, TRUE, 'Hypothetical companion world'),
  ('Betel-1', 3, 'Gas Giant', 82000, 1200, 642.5000, FALSE, TRUE, 'Hot outer giant'),
  ('Alph-1', 4, 'Super-Earth', 11500, 190, 97.0000, FALSE, TRUE, 'Rocky exoplanet'),
  ('Mirach-1', 5, 'Ice Giant', 29000, 5400, 199.0000, FALSE, TRUE, 'Cold outer world');

INSERT INTO moon (name, planet_id, diameter_km, orbital_days, distance_from_planet, is_spherical, has_life, description) VALUES
  ('Moon', 3, 3474, 27, 384400.00, TRUE, FALSE, 'Earth natural satellite'),
  ('Phobos', 4, 22, 1, 9376.00, FALSE, FALSE, 'Inner Martian moon'),
  ('Deimos', 4, 12, 1, 23463.00, FALSE, FALSE, 'Outer Martian moon'),
  ('Io', 5, 3643, 2, 421700.00, TRUE, FALSE, 'Volcanically active'),
  ('Europa', 5, 3122, 4, 671034.00, TRUE, FALSE, 'Subsurface ocean'),
  ('Ganymede', 5, 5268, 7, 1070412.00, TRUE, FALSE, 'Largest moon'),
  ('Callisto', 5, 4821, 17, 1882709.00, TRUE, FALSE, 'Heavily cratered'),
  ('Amalthea', 5, 167, 1, 181366.00, FALSE, FALSE, 'Inner Jovian moon'),
  ('Himalia', 5, 170, 250, 11460000.00, FALSE, FALSE, 'Irregular Jovian moon'),
  ('Titan', 6, 5150, 16, 1221870.00, TRUE, FALSE, 'Dense nitrogen atmosphere'),
  ('Enceladus', 6, 504, 1, 237948.00, TRUE, FALSE, 'Cryovolcanic plumes'),
  ('Mimas', 6, 396, 1, 185539.00, TRUE, FALSE, 'Herschel crater'),
  ('Rhea', 6, 1528, 5, 527108.00, TRUE, FALSE, 'Second-largest Saturnian moon'),
  ('Iapetus', 6, 1470, 79, 3560820.00, TRUE, FALSE, 'Two-tone coloration'),
  ('Dione', 6, 1123, 3, 377396.00, TRUE, FALSE, 'Ice cliffs'),
  ('Tethys', 6, 1062, 2, 294619.00, TRUE, FALSE, 'Odysseus crater'),
  ('Titania', 7, 1578, 9, 435910.00, TRUE, FALSE, 'Largest Uranian moon'),
  ('Oberon', 7, 1523, 13, 583520.00, TRUE, FALSE, 'Outermost major Uranian moon'),
  ('Miranda', 7, 472, 1, 129390.00, TRUE, FALSE, 'Extreme canyons'),
  ('Triton', 8, 2707, 6, 354759.00, TRUE, FALSE, 'Retrograde orbit');

INSERT INTO asteroid_belt (name, galaxy_id, estimated_objects, is_active, description) VALUES
  ('Main Belt', 1, 1900000, TRUE, 'Between Mars and Jupiter'),
  ('Kuiper Belt', 1, 100000, TRUE, 'Beyond Neptune'),
  ('Andromeda Dust Ring', 2, 500000, TRUE, 'Outer debris band');
