<template>
  <div style="max-width: 400px; margin: auto; padding: 20px;">
    <h2 style="text-align: center; font-weight: bold; margin-bottom: 20px;">
      Iniciar Sesión
    </h2>

    <form @submit.prevent="login">
      <div style="margin-bottom: 15px;">
        <label for="cedula">Cédula:</label>
        <input v-model="cedula" type="text" class="form-control" required />
      </div>

      <div style="margin-bottom: 20px;">
        <label for="password">Contraseña:</label>
        <input v-model="password" type="password" class="form-control" required />
      </div>

      <button type="submit" class="btn-verde">Iniciar sesión</button>
    </form>

    <p v-if="mensaje" :style="{ color: esError ? 'red' : 'green', marginTop: '15px', textAlign: 'center' }">{{ mensaje }}</p>
  </div>
</template>

<script>
import axios from 'axios'

export default {
  name: 'SignView',
  data() {
    return {
      cedula: '',
      password: '',
      mensaje: '',
      esError: false
    }
  },
  methods: {
    async login() {
      try {
        const response = await axios.post('http://localhost:4000/login', {
          cedula: this.cedula,
          password: this.password
        });
        this.mensaje = response.data.mensaje;
        this.esError = false;
      } catch (error) {
        this.mensaje = error.response?.data?.error || 'Error al iniciar sesión';
        this.esError = true;
      }
    }
  }
}
</script>

<style scoped>
input.form-control {
  width: 100%;
  padding: 10px;
  margin-top: 5px;
  margin-bottom: 10px;
  border: 1px solid #ccc;
  border-radius: 5px;
}

.btn-verde {
  width: 100%;
  padding: 10px;
  background-color: #2e7d32;
  color: white;
  border: none;
  border-radius: 5px;
  font-weight: bold;
  cursor: pointer;
}
.btn-verde:hover {
  background-color: #1b5e20;
}
</style>