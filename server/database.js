const mysql = require("mysql2/promise");

async function databaseConnection() {
  const connection = await mysql.createConnection({
    host: "localhost",
    user: "root",
    password: "",
    database: "user_lister"
  });

  console.log("DB Connected!");


/// Get Users ///
async function getUser() {
  try {
    const [rows] = await connection.execute(`
      SELECT 
        u.id,
        u.first_name,
        u.last_name,
        u.email,
        u.gender,
        u.role,
        u.age,
        u.phone,
        c.name AS company_name,
        a.city,
        a.state,
        b.card_type,
        cr.coin
      FROM users u
      LEFT JOIN companies c ON u.company_id = c.id
      LEFT JOIN addresses a ON u.address_id = a.id
      LEFT JOIN banks b ON u.bank_id = b.id
      LEFT JOIN crypto cr ON u.crypto_id = cr.id
      ORDER BY u.id ASC
    `);

    return rows;

  } catch (err) {
    console.error("Error fetching users:", err);
    throw err;
  }
}



// Close DB connection
async function close() {
  await connection.end();
  console.log("DB Closed!");
}

  // Return usable methods
  return {
    getUser,   
    close
  };
}

module.exports = databaseConnection;
