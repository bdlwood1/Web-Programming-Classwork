
const express = require("express");
const crypto = require("crypto");
const mysql = require("mysql2");
const path = require("path");
const session = require("express-session");
// Packages used for uploading and resizing profile pictures
const multer = require("multer");
const sharp = require("sharp");
const fs = require("fs");
const app = express();
// Creates the folder used to store profile pictures
const uploadDirectory = path.join(__dirname, "public", "uploads");

fs.mkdirSync(uploadDirectory, { recursive: true });

// Configures profile picture uploads
const profileUpload = multer({
    storage: multer.memoryStorage(),
    limits: {
        fileSize: 5 * 1024 * 1024,
        files: 1
    },
    fileFilter: function(req, file, callback) {
        const allowedTypes = [
            "image/jpeg",
            "image/png",
            "image/webp"
        ];

        if (allowedTypes.includes(file.mimetype)) {
            callback(null, true);
        } else {
            callback(new Error("Only JPG, PNG, and WebP images are allowed."));
        }
    }
});
// Reads information submitted through HTML forms
app.use(express.urlencoded({ extended: true }));

// Loads CSS, JavaScript, and public website files
app.use(express.static(path.join(__dirname, "public")));

// Creates session storage for logged-in users
app.use(session({
    secret: process.env.SESSION_SECRET ||
        crypto.randomBytes(32).toString("hex"),
    resave: false,
    saveUninitialized: false,
    cookie: {
        httpOnly: true,
        sameSite: "lax"
    }
}));

// Connects to the existing MySQL database
const conn = mysql.createConnection({
    host: "localhost",
    user: "root",
    password: "",
    database: "web_programming",
    port: 3306
});

conn.connect(function(err) {
    if (err) {
        console.log("Database connection failed:", err);
    } else {
        console.log("Database connection established");
    }
});

// Allows database queries to use async and await
const db = conn.promise();

// Creates a password hash using a salt
function hashPassword(password, salt) {
    return crypto.pbkdf2Sync(
        password, salt, 100000, 64, "sha512"
    ).toString("hex");
}

// Prevents database values from being interpreted as HTML
function escapeHTML(value) {
    return String(value ?? "")
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;")
        .replace(/'/g, "&#39;");
}

// Allows only valid HTTP and HTTPS links
function safeURL(value) {
    try {
        const url = new URL(value);

        if (url.protocol === "https:" ||
            url.protocol === "http:") {
            return escapeHTML(url.href);
        }
    } catch (err) {
        return "";
    }

    return "";
}

// Protects pages that require a registered account
function requireLogin(req, res, next) {
    if (!req.session.userId) {
        return res.redirect("/login.html");
    }

    next();
}

// Creates the account dropdown on every page
function profileMenu(req) {
    const loggedIn = Boolean(req.session.userId);

    const username = loggedIn
        ? escapeHTML(req.session.username)
        : "Guest";

    const links = loggedIn
        ? `
            <a href="/profile">View Profile</a>
            <a href="/collection">My Collection</a>
            <a href="/logout">Sign Out</a>
          `
        : `
            <a href="/login.html">Login</a>
            <a href="/register.html">Register</a>
          `;

    return `
        <div class="profile-menu">
            <span class="profile-username">${username}</span>

            <details class="profile-dropdown">
                <summary aria-label="Open account menu">
                    <span class="profile-avatar">
    ${loggedIn && req.session.profilePicture
        ? `<img src="${escapeHTML(req.session.profilePicture)}"
                alt="Profile Picture"
                class="avatar-image">`
        : "👤"}
</span>
                </summary>

                <div class="profile-dropdown-content">
                    ${links}
                </div>
            </details>
        </div>
    `;
}

// Creates the main navigation menu
function navigation() {
    return `
        <nav class="main-nav">
            <a href="/">Home</a>
            <a href="/dictionary">Dictionary</a>
            <a href="/collection">My Collection</a>
            <a href="/about">About</a>
        </nav>
    `;
}

// Creates a complete website page
function renderPage(req, title, content) {
    return `
        <!DOCTYPE html>
        <html lang="en">
        <head>
            <meta charset="UTF-8">
            <meta name="viewport"
                  content="width=device-width, initial-scale=1.0">

            <title>${escapeHTML(title)} | LEGO Star Wars Hub</title>

            <link rel="stylesheet" href="/styles.css">
        </head>

        <body>
<!-- Shared website header and navigation -->
<header class="site-header">
    <div class="header-top">
        <a href="/" class="site-logo">
            LEGO STAR WARS HUB
        </a>

        ${profileMenu(req)}
    </div>

    <div class="header-navigation">
        ${navigation()}
    </div>
</header>

            <main>
                ${content}
            </main>

            <footer>
                <p>LEGO Star Wars Hub</p>
                <p>Catalog data provided by
                    <a href="https://rebrickable.com/"
                       target="_blank"
                       rel="noopener noreferrer">
                        Rebrickable
                    </a>
                </p>
            </footer>
        </body>
        </html>
    `;
}

// Creates external shopping and catalog links
function figureLinks(figure) {
    const links = [
        ["BrickLink", figure.bricklink_url],
        ["LEGO Store", figure.lego_url],
        ["Brickset", figure.brickset_url]
    ];

    return links.map(function(link) {
        const url = safeURL(link[1]);

        if (!url) return "";

        return `
            <a href="${url}"
               target="_blank"
               rel="noopener noreferrer">
                ${link[0]}
            </a>
        `;
    }).join(" ");
}

// Creates a minifigure card for the dictionary
function figureCard(req, figure) {
    const image = safeURL(figure.image_url);

    const collectionButton = req.session.userId
        ? `
            <form action="/collection/add" method="POST"
                  class="collection-form">

                <input type="hidden"
                       name="minifigure_id"
                       value="${figure.id}">

                <button type="submit">
                    Add to My Collection
                </button>
            </form>
          `
        : `
            <p>
                <a href="/login.html">
                    Login to Add to Collection
                </a>
            </p>
          `;

    return `
        <article class="figure-card">

            ${image ? `
                <img src="${image}"
                     alt="${escapeHTML(figure.name)}"
                     width="180"
                     loading="lazy">
            ` : ""}

            <h3>${escapeHTML(figure.name)}</h3>

            <p>
                Character: ${escapeHTML(figure.character_name)}
            </p>

            <p>
                Catalog ID: ${escapeHTML(figure.figure_number)}
            </p>

            <p>
                Release Year:
                ${escapeHTML(figure.release_year || "Unknown")}
            </p>

            <div class="figure-links">
                ${figureLinks(figure)}
            </div>

            ${collectionButton}
        </article>
    `;
}

// Displays all main Star Wars characters on the homepage
app.get("/", async function(req, res) {
    try {
        const [characters] = await db.query(`
            SELECT c.*,
                COUNT(m.id) AS figure_count,
                (
                    SELECT m2.image_url
                    FROM minifigures m2
                    WHERE m2.character_id = c.id
                    AND m2.image_url IS NOT NULL
                    ORDER BY m2.id
                    LIMIT 1
                ) AS preview_image
            FROM characters c
            LEFT JOIN minifigures m
                ON c.id = m.character_id
            GROUP BY c.id
            ORDER BY c.name
        `);

        const [totals] = await db.query(`
            SELECT COUNT(*) AS total FROM minifigures
        `);

        const cards = characters.map(function(character) {
            const image = safeURL(character.preview_image);

            return `
                <article class="character-card">

                    ${image ? `
                        <img src="${image}"
                             alt="${escapeHTML(character.name)}"
                             width="150"
                             loading="lazy">
                    ` : ""}

                    <h3>${escapeHTML(character.name)}</h3>

                    <p>${escapeHTML(character.affiliation)}</p>

                    <p>
                        ${character.figure_count}
                        Minifigure Variations
                    </p>

                    <a href="/character/${character.id}">
                        View Character
                    </a>
                </article>
            `;
        }).join("");

        res.send(renderPage(req, "Home", `
            <section class="hero">
                <h2>Explore the LEGO Star Wars Galaxy</h2>

                <p>
                    Discover characters, browse minifigures,
                    and build your own personal collection.
                </p>


                <a href="/dictionary">
                    Explore the Dictionary
                </a>
            </section>

            <h2>Browse Characters</h2>

            <div class="character-grid">
                ${cards}
            </div>
        `));

    } catch (err) {
        console.log(err);
        res.status(500).send("Unable to load characters.");
    }
});

// Displays a searchable dictionary of all minifigures
app.get("/dictionary", async function(req, res) {
    try {
        const search = typeof req.query.search === "string"
            ? req.query.search.trim()
            : "";

        const term = "%" + search + "%";

        const [figures] = await db.query(`
            SELECT m.*, c.name AS character_name
            FROM minifigures m
            JOIN characters c ON m.character_id = c.id
            WHERE m.name LIKE ?
               OR c.name LIKE ?
               OR m.figure_number LIKE ?
               OR c.affiliation LIKE ?
            ORDER BY c.name, m.release_year, m.name
        `, [term, term, term, term]);

        const cards = figures.map(function(figure) {
            return figureCard(req, figure);
        }).join("");

        res.send(renderPage(req, "Dictionary", `
            <h2>Minifigure Dictionary</h2>

            <p>Explore the LEGO Star Wars minifigure catalog.</p>

            <form action="/dictionary" method="GET"
                  class="search-form">

                <input type="search"
                       name="search"
                       placeholder="Search characters or minifigures"
                       value="${escapeHTML(search)}">

                <button type="submit">Search</button>
            </form>

            <p>${figures.length} minifigures found.</p>

            <div class="figure-grid">
                ${cards || "<p>No minifigures found.</p>"}
            </div>
        `));

    } catch (err) {
        console.log(err);
        res.status(500).send("Unable to load dictionary.");
    }
});

// Displays a character and all associated minifigures
app.get("/character/:id", async function(req, res) {
    try {
        const [characters] = await db.query(`
            SELECT * FROM characters WHERE id = ?
        `, [req.params.id]);

        if (!characters.length) {
            return res.status(404).send("Character not found.");
        }

        const character = characters[0];

        const [figures] = await db.query(`
            SELECT m.*, c.name AS character_name
            FROM minifigures m
            JOIN characters c ON m.character_id = c.id
            WHERE c.id = ?
            ORDER BY m.release_year, m.name
        `, [character.id]);

        const cards = figures.map(function(figure) {
            return figureCard(req, figure);
        }).join("");

        res.send(renderPage(req, character.name, `
            <h2>${escapeHTML(character.name)}</h2>

            <p>${escapeHTML(character.description)}</p>

            <p>
                Affiliation:
                ${escapeHTML(character.affiliation)}
            </p>

            <h2>Minifigure Variations</h2>

            <div class="figure-grid">
                ${cards}
            </div>

            <p><a href="/">Back to Characters</a></p>
        `));

    } catch (err) {
        console.log(err);
        res.status(500).send("Unable to load character.");
    }
});

// Displays the registration form
app.get("/register.html", function(req, res) {
    res.send(renderPage(req, "Register", `
        <h2>Create an Account</h2>

        <p>Register to start your personal LEGO collection.</p>

        <form action="/register" method="POST">

            <label for="username">Username:</label>
            <input type="text" id="username"
                   name="username" maxlength="50" required>

            <label for="email">Email:</label>
            <input type="email" id="email"
                   name="email" maxlength="100" required>

            <label for="password">Password:</label>
            <input type="password" id="password"
                   name="password" minlength="8" required>

            <button type="submit">Register</button>
        </form>

        <p>Already have an account?
            <a href="/login.html">Login here</a>
        </p>
    `));
});

// Registers a new user in the database
app.post("/register", async function(req, res) {
    try {
        const { username, email, password } = req.body;

        // Validates registration information
        if (
            typeof username !== "string" ||
            typeof email !== "string" ||
            typeof password !== "string" ||
            !username.trim() ||
            !email.trim() ||
            username.length > 50 ||
            email.length > 100 ||
            password.length < 8
        ) {
            return res.status(400).send(renderPage(
                req, "Register", `
                <h2>Please enter valid registration information.</h2>
                <a href="/register.html">Try Again</a>
            `));
        }

        // Checks whether the username or email already exists
        const [existing] = await db.query(`
            SELECT id FROM users
            WHERE username = ? OR email = ?
        `, [username.trim(), email.trim()]);

        if (existing.length) {
            return res.send(renderPage(req, "Register", `
                <h2>Username or email already exists.</h2>
                <a href="/register.html">Try Again</a>
            `));
        }

        // Hashes the password before storing it
        const salt = crypto.randomBytes(16).toString("hex");
        const storedPassword =
            salt + ":" + hashPassword(password, salt);

        await db.query(`
            INSERT INTO users (username, email, password_hash)
            VALUES (?, ?, ?)
        `, [username.trim(), email.trim(), storedPassword]);

        res.send(renderPage(req, "Registered", `
            <h2>You have successfully registered!</h2>
            <a href="/login.html">Go to Login</a>
        `));

    } catch (err) {
        console.log(err);
        res.status(500).send("Registration failed.");
    }
});

// Displays the login form
app.get("/login.html", function(req, res) {
    res.send(renderPage(req, "Login", `
        <h2>Login to Your Account</h2>

        <p>Welcome back! Enter your username and password.</p>

        <form action="/login" method="POST">

            <label for="username">Username:</label>
            <input type="text" id="username"
                   name="username" required>

            <label for="password">Password:</label>
            <input type="password" id="password"
                   name="password" required>

            <button type="submit">Login</button>
        </form>

        <p>Don't have an account?
            <a href="/register.html">Register here</a>
        </p>
    `));
});

// Checks login credentials and creates a user session
app.post("/login", async function(req, res) {
    try {
        const { username, password } = req.body;

        if (typeof username !== "string" ||
            typeof password !== "string") {
            return res.status(400).send("Invalid login information.");
        }

        const [users] = await db.query(`
            SELECT id, username, password_hash, profile_picture
            FROM users
            WHERE username = ?
            AND password_hash IS NOT NULL
        `, [username]);

        let matchedUser = null;

        // Compares the entered password with the saved hash
        for (const user of users) {
            const stored = user.password_hash.split(":");

            if (stored.length !== 2) continue;

            const [salt, savedHash] = stored;
            const enteredHash = hashPassword(password, salt);

            const saved = Buffer.from(savedHash, "hex");
            const entered = Buffer.from(enteredHash, "hex");

            if (saved.length === entered.length &&
                crypto.timingSafeEqual(saved, entered)) {
                matchedUser = user;
                break;
            }
        }

        if (!matchedUser) {
            return res.send(renderPage(req, "Login Failed", `
                <h2>The login credentials were incorrect.</h2>
                <a href="/login.html">Back to Login</a>
            `));
        }

        // Creates a new session after successful login
        req.session.regenerate(function(err) {
            if (err) {
                return res.status(500).send("Session error.");
            }

            // Stores the account ID and username
            req.session.userId = matchedUser.id;
            req.session.username = matchedUser.username;
            req.session.profilePicture = matchedUser.profile_picture || null;
            req.session.save(function(err) {
                if (err) {
                    return res.status(500).send("Session error.");
                }

                res.send(renderPage(req, "Welcome", `
                    <h2>You have logged in successfully!</h2>

                    <p>
                        Welcome back,
                        ${escapeHTML(matchedUser.username)}!
                    </p>

                    <p><a href="/">Browse Characters</a></p>
                    <p><a href="/profile">View Your Profile</a></p>
                    <p><a href="/collection">My Collection</a></p>
                `));
            });
        });

    } catch (err) {
        console.log(err);
        res.status(500).send("Login error.");
    }
});

// Displays the logged-in user's personal profile
app.get("/profile", requireLogin, async function(req, res) {
    try {
        const [stats] = await db.query(`
            SELECT COUNT(*) AS unique_figures,
                   COALESCE(SUM(quantity), 0) AS total_figures
            FROM collections
            WHERE user_id = ?
        `, [req.session.userId]);

        res.send(renderPage(req, "Profile", `
            <h2>Your Profile</h2>

            <div class="profile-card">
                <div class="large-avatar">
    ${req.session.profilePicture
        ? `<img src="${escapeHTML(req.session.profilePicture)}"
                alt="Profile Picture"
                class="large-avatar-image">`
        : "👤"}
</div>

<!-- Allows users to upload a new profile picture -->
<form action="/profile/picture" method="POST"
      enctype="multipart/form-data">

    <label for="profilePicture">Change Profile Picture</label>

    <input type="file" id="profilePicture"
           name="profilePicture"
           accept="image/jpeg,image/png,image/webp"
           required>

    <button type="submit">Upload Profile Picture</button>
</form>

<!-- Allows users to remove their current profile picture -->
${req.session.profilePicture ? `
    <form action="/profile/picture/remove" method="POST">
        <button type="submit">Remove Profile Picture</button>
    </form>
` : ""}

                <h2>${escapeHTML(req.session.username)}</h2>

                <p>You are currently logged in.</p>

                <p>
                    Unique Minifigures: ${stats[0].unique_figures}
                </p>

                <p>
                    Total Minifigures: ${stats[0].total_figures}
                </p>

                <a href="/collection">View My Collection</a>
            </div>

            <p><a href="/logout">Sign Out</a></p>
        `));

    } catch (err) {
        console.log(err);
        res.status(500).send("Unable to load profile.");
    }
});

// Displays only the current user's personal collection
app.get("/collection", requireLogin, async function(req, res) {
    try {
        const [figures] = await db.query(`
            SELECT co.id AS collection_id,
                   co.quantity,
                   co.condition,
                   co.notes,
                   m.*,
                   c.name AS character_name
            FROM collections co
            JOIN minifigures m ON co.minifigure_id = m.id
            JOIN characters c ON m.character_id = c.id
            WHERE co.user_id = ?
            ORDER BY c.name, m.name
        `, [req.session.userId]);

        const total = figures.reduce(function(sum, figure) {
            return sum + Number(figure.quantity);
        }, 0);

        const cards = figures.map(function(figure) {
            const image = safeURL(figure.image_url);

            return `
                <article class="collection-card">

                    ${image ? `
                        <img src="${image}"
                             alt="${escapeHTML(figure.name)}"
                             width="180"
                             loading="lazy">
                    ` : ""}

                    <h3>${escapeHTML(figure.name)}</h3>

                    <p>
                        Catalog ID:
                        ${escapeHTML(figure.figure_number)}
                    </p>

                    <div class="figure-links">
                        ${figureLinks(figure)}
                    </div>

                    <form action="/collection/update"
                          method="POST">

                        <input type="hidden"
                               name="collection_id"
                               value="${figure.collection_id}">

                        <!-- Quantity adjustment controls -->
<label>Quantity:</label>

<div class="quantity-control">

    <button type="button"
        aria-label="Decrease quantity"
        onclick="this.nextElementSibling.stepDown()">
        −
    </button>

    <input type="number"
           name="quantity"
           min="1"
           max="9999"
           value="${figure.quantity}"
           required>

    <button type="button"
        aria-label="Increase quantity"
        onclick="this.previousElementSibling.stepUp()">
        +
    </button>

</div>

                        <label>Condition:</label>

                        <select name="condition">
                            ${["New", "Like New", "Good",
                               "Fair", "Poor"].map(function(condition) {
                                return `
                                    <option value="${condition}"
                                        ${figure.condition === condition
                                            ? "selected" : ""}>
                                        ${condition}
                                    </option>
                                `;
                            }).join("")}
                        </select>

                        <label>Notes:</label>

                        <textarea name="notes"
                                  maxlength="2000"
                                  placeholder="Add personal notes">${escapeHTML(figure.notes)}</textarea>

                        <button type="submit">Save Changes</button>
                    </form>

                    <form action="/collection/remove"
                          method="POST"
                          class="remove-form">

                        <input type="hidden"
                               name="collection_id"
                               value="${figure.collection_id}">

                        <button type="submit">
                            Remove from Collection
                        </button>
                    </form>
                </article>
            `;
        }).join("");

        res.send(renderPage(req, "My Collection", `
            <h2>My Collection</h2>

            <p>
                Welcome to
                ${escapeHTML(req.session.username)}'s
                personal LEGO Star Wars collection.
            </p>

<!-- Displays the user's collection statistics -->
<div class="collection-stats">

    <div class="stat-card">
        <p>Total Minifigures</p>
        <h3>${total}</h3>
    </div>

    <div class="stat-card">
        <p>Unique Minifigures</p>
        <h3>${figures.length}</h3>
    </div>

</div>

            <p><a href="/dictionary">Browse More Minifigures</a></p>

            <div class="collection-grid">
                ${cards || `
                    <p>Your collection is currently empty.</p>
                    <p>Add minifigures from the dictionary!</p>
                `}
            </div>
        `));

    } catch (err) {
        console.log(err);
        res.status(500).send("Unable to load collection.");
    }
});

// Adds a minifigure to the current user's collection
app.post("/collection/add", requireLogin, async function(req, res) {
    try {
        const id = Number(req.body.minifigure_id);

        if (!Number.isInteger(id) || id < 1) {
            return res.status(400).send("Invalid minifigure.");
        }

        // Increases quantity if the figure is already owned
        await db.query(`
            INSERT INTO collections
                (user_id, minifigure_id, quantity)
            VALUES (?, ?, 1)
            ON DUPLICATE KEY UPDATE
                quantity = LEAST(quantity + 1, 9999)
        `, [req.session.userId, id]);

        res.redirect("/collection");

    } catch (err) {
        console.log(err);
        res.status(500).send("Unable to add minifigure.");
    }
});

// Updates quantity, condition, and personal notes
app.post("/collection/update", requireLogin, async function(req, res) {
    try {
        const quantity = Number(req.body.quantity);
        const id = Number(req.body.collection_id);
        const condition = req.body.condition;
        const notes = req.body.notes;

        const conditions = [
            "New", "Like New", "Good", "Fair", "Poor"
        ];

        if (
            !Number.isInteger(quantity) ||
            quantity < 1 ||
            quantity > 9999 ||
            !Number.isInteger(id) ||
            id < 1 ||
            !conditions.includes(condition) ||
            typeof notes !== "string" ||
            notes.length > 2000
        ) {
            return res.status(400).send("Invalid collection information.");
        }

        // Restricts changes to entries owned by the logged-in user
        await db.query(`
            UPDATE collections
            SET quantity = ?, \`condition\` = ?, notes = ?
            WHERE id = ? AND user_id = ?
        `, [
            quantity,
            condition,
            notes,
            id,
            req.session.userId
        ]);

        res.redirect("/collection");

    } catch (err) {
        console.log(err);
        res.status(500).send("Unable to update collection.");
    }
});

// Removes a minifigure from the user's personal collection
app.post("/collection/remove", requireLogin, async function(req, res) {
    try {
        const id = Number(req.body.collection_id);

        if (!Number.isInteger(id) || id < 1) {
            return res.status(400).send("Invalid collection entry.");
        }

        await db.query(`
            DELETE FROM collections
            WHERE id = ? AND user_id = ?
        `, [id, req.session.userId]);

        res.redirect("/collection");

    } catch (err) {
        console.log(err);
        res.status(500).send("Unable to remove minifigure.");
    }
});

// Displays information about the website
app.get("/about", function(req, res) {
    res.send(renderPage(req, "About", `
        <h2>About LEGO Star Wars Hub</h2>

        <p>
            LEGO Star Wars Hub was created as a web programming
            project for LEGO Star Wars fans and collectors.
        </p>

        <p>
            The website allows visitors to explore characters,
            discover minifigure variations, and create their
            own personal collections.
        </p>

        <p>
            This project uses HTML, CSS, JavaScript,
            Node.js, Express, MySQL, and session storage.
        </p>

        <h2>External Resources</h2>

        <p><a href="https://www.bricklink.com/"
              target="_blank" rel="noopener noreferrer">
              BrickLink</a></p>

        <p><a href="https://www.lego.com/"
              target="_blank" rel="noopener noreferrer">
              Official LEGO Store</a></p>

        <p><a href="https://brickset.com/"
              target="_blank" rel="noopener noreferrer">
              Brickset</a></p>

        <p><a href="https://rebrickable.com/"
              target="_blank" rel="noopener noreferrer">
              Rebrickable - Catalog Data Source</a></p>

        <h2>Connect With Me</h2>

        <p><a href="https://github.com/bdlwood1"
              target="_blank" rel="noopener noreferrer">
              GitHub</a></p>

        <p><a href="https://www.instagram.com/burai.su/"
              target="_blank" rel="noopener noreferrer">
              Instagram</a></p>

        <p>
            This is an unofficial fan project and is not
            affiliated with LEGO or Lucasfilm.
        </p>
    `));
});
// Allows logged-in users to upload a profile picture
app.post("/profile/picture", requireLogin, function(req, res) {
    profileUpload.single("profilePicture")(req, res, async function(err) {
        if (err) {
            return res.status(400).send(renderPage(req, "Upload Error", `
                <h2>${escapeHTML(err.message)}</h2>
                <a href="/profile">Back to Profile</a>
            `));
        }

        if (!req.file) {
            return res.redirect("/profile");
        }

        try {
            // Creates a unique filename for the profile picture
            const filename = "profile-" + req.session.userId
                + "-" + crypto.randomUUID() + ".webp";

            const filePath = path.join(uploadDirectory, filename);
            const imageURL = "/uploads/" + filename;

            // Validates the uploaded image format
            const image = sharp(req.file.buffer, {
                limitInputPixels: 25000000
            });

            const metadata = await image.metadata();

            if (!["jpeg", "png", "webp"].includes(metadata.format)) {
                throw new Error("Invalid image format.");
            }

            // Resizes and converts the image
            await image
                .rotate()
                .resize(300, 300, { fit: "cover" })
                .webp({ quality: 85 })
                .toFile(filePath);

            // Saves the profile picture to the user's account
            try {
                await db.query(`
                    UPDATE users
                    SET profile_picture = ?
                    WHERE id = ?
                `, [imageURL, req.session.userId]);
            } catch (error) {
                await fs.promises.unlink(filePath).catch(() => {});
                throw error;
            }

            // Updates the current login session
            req.session.profilePicture = imageURL;

            res.redirect("/profile");

        } catch (error) {
            console.log("Profile picture upload error:", error);

            res.status(400).send(renderPage(req, "Upload Error", `
                <h2>Unable to upload profile picture.</h2>
                <a href="/profile">Try Again</a>
            `));
        }
    });
});

// Allows logged-in users to remove their profile picture
app.post("/profile/picture/remove", requireLogin, async function(req, res) {
    try {
        // Removes the saved profile picture from the database
        await db.query(`
            UPDATE users
            SET profile_picture = NULL
            WHERE id = ?
        `, [req.session.userId]);

        // Restores the default profile avatar
        req.session.profilePicture = null;

        res.redirect("/profile");

    } catch (error) {
        console.log("Profile picture removal error:", error);

        res.status(500).send(renderPage(req, "Error", `
            <h2>Unable to remove profile picture.</h2>
            <a href="/profile">Back to Profile</a>
        `));
    }
});
// Destroys the session when the user signs out
app.get("/logout", function(req, res) {
    req.session.destroy(function(err) {
        if (err) {
            return res.status(500).send("Logout failed.");
        }

        res.clearCookie("connect.sid");

        // Returns the visitor to the homepage in Guest mode
        res.redirect("/");
    });
});

// Starts the Node.js server
app.listen(3000, function() {
    console.log("Server running on port 3000");
});
