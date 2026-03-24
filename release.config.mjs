const isGitLab = !!process.env.GITLAB_CI;

export default {
  branches: ['main'],
  tagFormat: '${version}',
  plugins: [
    '@semantic-release/commit-analyzer',
    '@semantic-release/release-notes-generator',
    ['@semantic-release/npm', { npmPublish: false }],
    isGitLab ? '@semantic-release/gitlab' : '@semantic-release/github',
  ],
};
