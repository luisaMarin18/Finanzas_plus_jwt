import express from "express";
import { registerUser, loginUser } from "../controllers/authController.js";

const router = express.Router();

router.post("/register", registerUser);
router.post("/login", loginUser);

// Ruta de prueba opcional (para verificar conexión desde el navegador)
router.get("/", (req, res) => {
  res.json({ message: "Ruta /api/auth funcionando correctamente " });
});

export default router;
