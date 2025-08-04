<template>
  <div class="hello">
    <h1>{{ msg }}</h1>
    <p>
      Sistema Distribuido para SignUp y Login ,<br>
    </p>
    <h3>UNIVERSIDAD CENTRAL DEL ECUADOR</h3>
    
    <h3>SISTEMAS DE INFORMACIÓN</h3>
    
    <h3>PROGRAMACIN DISTRIBUIDA</h3>
    
  </div>
</template>

<script>
export default {
  name: 'HelloWorld',
  props: {
    msg: String
  }
}
</script>

<!-- Add "scoped" attribute to limit CSS to this component only -->
<style scoped>
h3 {
  margin: 40px 0 0;
}
ul {
  list-style-type: none;
  padding: 0;
}
li {
  display: inline-block;
  margin: 0 10px;
}
a {
  color: #42b983;
}
</style>
