const databaseConnection = require("../database");

exports.getUser = async (req, res) => {
  try {
    const db = await databaseConnection();
    const users = await db.getUser();
    await db.close();

    res.render('list', { users });

  } catch (err) {
    console.error("Get User Error:", err);
    res.status(500).send("Failed fetching user");
  }
};