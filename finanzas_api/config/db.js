import mongoose from 'mongoose';
import dotenv from 'dotenv';

dotenv.config();

export const connectDB = async () => {
  try {
    await mongoose.connect(process.env.MONGO_URI);
    console.log('Base de datos MongoDB conectada');
  } catch (err) {
    console.error('Error de conexión a la BD:', err);
  }
};
