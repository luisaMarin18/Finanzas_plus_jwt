import express from 'express';
import mongoose from 'mongoose';
import cors from 'cors';
import dotenv from 'dotenv';
import authRoutes from './routes/authRoutes.js';

dotenv.config();
const app = express();

app.use(cors());
app.use(express.json());

// Conectar a MongoDB local
mongoose.connect(process.env.MONGO_URI)
  .then(() => console.log('MongoDB conectado correctamente'))
  .catch(err => console.error('Error al conectar MongoDB:', err));

// Rutas principales
app.use('/api/auth', authRoutes);

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => console.log(`Servidor corriendo en puerto ${PORT}`));
