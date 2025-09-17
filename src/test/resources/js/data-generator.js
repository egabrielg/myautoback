function randomInt(max) {
  return Math.floor(Math.random() * max);
}
function randomEmail(prefix) {
  prefix = prefix || 'qa';
  return prefix + '_' + Date.now() + '@example.com';
}
function randomUser() {
  return {
    nome: 'User_' + randomInt(100000),
    email: randomEmail('user'),
    password: 'Pwd!' + randomInt(10000)
  };
}
function fn(){ return { randomInt: randomInt, randomEmail: randomEmail, randomUser: randomUser }; }