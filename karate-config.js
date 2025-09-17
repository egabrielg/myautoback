function fn() {
  var config = {};
  config.baseUrl = 'https://serverest.dev';
  config.timeout = 10000;
  config.defaultHeaders = { 'Content-Type': 'application/json' };
  config.dataGenerator = {
    randomEmail: function(prefix) {
      var p = prefix || 'qa';
      var rand = Math.floor(Math.random() * 100000);
      return p + rand + '@example.com';
    },
    randomString: function(len) {
      var s = '';
      var chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
      for (var i = 0; i < len; i++) {
        s += chars.charAt(Math.floor(Math.random() * chars.length));
      }
      return s;
    },
    randomUser: function() {
      var name = 'User_' + this.randomString(6);
      var email = this.randomEmail('user');
      var password = 'Passw0rd!' + this.randomString(3);
      return { nome: name, email: email, password: password };
    }
  };
  return config;
}