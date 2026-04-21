class ApiUrl {
  // ⚠️ Dùng cho Android Emulator
  static const baseUrl = 'http://localhost:5134/';

  // ================= AUTH =================
  static const register = 'auth/register';
  static const login = 'auth/signup';

  // ================= PROJECT =================
  static const projects = 'api/projects';
  static const projectById = 'api/projects/'; // + {id}
  static const searchProject = 'api/projects/search';
  static const projectInvite = "api/projects/invite";
  static const acceptInvitation = "api/projects/accept_invitation";

  // ================= ISSUE =================
  static const issues = 'api/issues';
  static const issueById = 'api/issues/'; // + {id}
  static const issueByProject = 'api/issues/project/'; // + {projectId}

  // ================= COMMENT =================
  static const comments = 'api/comments'; // POST
  static const commentByIssue = 'api/comments/'; // + {issueId}

  // ================= MESSAGE =================
  static const sendMessage = 'api/message/send';
  static const chatByProject = 'api/message/chat/'; // + {projectId}

  // ================= USER =================
  static const profile = 'api/users/profile';
  static const adminUsers = 'api/users/admin';
}