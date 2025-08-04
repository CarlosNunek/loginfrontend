<template>
  <div class="registro">
    <h1>Registro de Usuario</h1>
    <form @submit.prevent="registrarUsuario">
      <label>Cédula:</label>
      <input v-model="usuario.cedula" placeholder="Ej: 1729230930" required />

      <label>Nombres:</label>
      <input v-model="usuario.nombres" placeholder="Ej: Alicia Bertha" required />

      <label>Apellidos:</label>
      <input v-model="usuario.apellidos" placeholder="Ej: Marvella Dominguez" required />

      <label>Email:</label>
      <input type="email" v-model="usuario.email" placeholder="Ej: ejemplo@mail.com" required />

      <label>Contraseña:</label>
      <input type="password" v-model="usuario.password" placeholder="Contraseña segura" required />

      <button class="btn-verde" type="submit">Registrar</button>
    </form>

    <p v-if="mensaje" class="mensaje">{{ mensaje }}</p>
  </div>
</template>

<script>
import axios from 'axios'

export default {
  name: 'SignupView',
  data() {
    return {
      usuario: {
        cedula: '',
        nombres: '',
        apellidos: '',
        email: '',
        password: ''
      },
      mensaje: ''
    }
  },
  methods: {
    async registrarUsuario() {
      try {
        const response = await axios.post('http://localhost:5000/api/registrar_usuario', this.usuario)
        this.mensaje = 'Usuario registrado correctamente'
        console.log(response.data)
        // Redirigir al login, por ejemplo:
        // this.$router.push('/login')
      } catch (error) {
        console.error(error)
        this.mensaje = 'Error al registrar usuario'
      }
    }
  }
}
</script>

<style scoped>
.registro {
  max-width: 500px;
  margin: 2rem auto;
  padding: 1.5rem;
  font-family: Arial, sans-serif;
  background-color: #f9f9f9;
  border-radius: 10px;
  box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

form label {
  display: block;
  margin-top: 1rem;
  font-weight: bold;
}

form input {
  width: 100%;
  padding: 0.6rem;
  margin-top: 0.2rem;
  border: 1px solid #ccc;
  border-radius: 4px;
}

.btn-verde {
  margin-top: 1.5rem;
  padding: 12px;
  background-color: #2e7d32;
  color: white;
  border: none;
  border-radius: 6px;
  font-weight: bold;
  cursor: pointer;
  width: 100%;
}

.btn-verde:hover {
  background-color: #1b5e20;
}

.mensaje {
  margin-top: 1rem;
  font-weight: bold;
  color: #2e7d32;
  text-align: center;
}
</style>
