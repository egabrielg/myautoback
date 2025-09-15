function generateUser() {
  var uuid = java.util.UUID.randomUUID() + '';
  return {
    nome: 'Usuario ' + uuid.substring(0, 5),
    email: 'user' + uuid.substring(0, 8) + '@test.com',
    password: '12345',
    administrador: 'false'
  };
}

function generateInvalidUser() {
  return {
    nome: '',
    email: 'not-an-email',
    password: '',
    administrador: 'false'
  };
}

function() {
  return {
    generateUser: generateUser,
    generateInvalidUser: generateInvalidUser
  };
}
