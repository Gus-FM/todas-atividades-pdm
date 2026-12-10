// Crie um OAuth App em https://github.com/settings/developers
//   Homepage URL:            http://localhost
//   Authorization callback:  http://localhost
// e cole aqui o Client ID e o Client Secret gerados.
//
// ATENÇÃO: não publique o secret verdadeiro no GitHub.
const githubClientId = 'COLE_SEU_CLIENT_ID_AQUI';
const githubClientSecret = 'COLE_SEU_CLIENT_SECRET_AQUI';

// Permissões pedidas ao usuário.
const githubScopes = ['repo', 'read:org'];
