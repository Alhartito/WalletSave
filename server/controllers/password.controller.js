const bcrypt = require("bcryptjs");
const pool = require("../db");
const jwtGenerator = require("../utils/jwtGenerator");
const { QUERIES } = require("../utils/constants");

//FORGOT PASSWORD CONTROLLER
module.exports.forgot_password = async (req, res) => {
  try {
    //1. destructure the email from the req.body
    const { email } = req.body;

    //2. get the user from the database
    const user = await pool.query(QUERIES.GET_USER_BY_EMAIL, [email]);

    //3. check if doesn't exist and return an error else return the email of the user as response
    if (user.rows.length === 0) {
      return res.status(404).json({
        error: "Sorry! An account with that email address doesn't exist",
      });
    } else {
      return res.status(200).json({
        email: user.rows[0].email,
      });
    }
  } catch (err) {
    console.error("Forgot password error:", err);
    return res.status(500).json({
      error: "An unexpected error occurred. Please try again later.",
    });
  }
};

//RESET PASSWORD CONTROLLER
module.exports.reset_password = async (req, res) => {
  try {
    //1. destructure the email and  new password from the req.body
    const { email, password } = req.body;

    //2. get the user from the database
    const user = await pool.query(QUERIES.GET_USER_BY_EMAIL, [
      email,
    ]);

    //3. check if user doesn't exists and return an error else reset the password
    if (user.rows.length === 0) {
      return res.status(404).json({
        error: "Sorry! An account with that email address doesn't exist",
      });
    }

    //encrypt the new password
    const hashedPassword = await bcrypt.hash(password, 10);

    await pool.query("UPDATE users SET password=$2 WHERE email=$1", [
      email,
      hashedPassword,
    ]);

    //generate a token
    const token = jwtGenerator(user.rows[0].user_id);

    return res.status(200).json({
      password: "Password updated successfully!",
      token,
    });

  } catch (err) {
    console.error("Reset password error:", err);
    return res.status(500).json({
      error: "An error occured while reseting your password. Please try again!",
    });
  }
};
