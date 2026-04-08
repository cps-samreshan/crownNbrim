using System;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.Security;
using crownNbrim.Models;

namespace crownNbrim.Services
{
    public static class AuthHelper
    {
        private const int SaltSize = 16;
        private const int HashSize = 20;
        private const int Iterations = 10000;

        public static string HashPassword(string password)
        {
            byte[] salt;
            new RNGCryptoServiceProvider().GetBytes(salt = new byte[SaltSize]);
            var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations);
            var hash = pbkdf2.GetBytes(HashSize);
            var hashBytes = new byte[SaltSize + HashSize];
            Array.Copy(salt, 0, hashBytes, 0, SaltSize);
            Array.Copy(hash, 0, hashBytes, SaltSize, HashSize);
            return Convert.ToBase64String(hashBytes);
        }

        public static bool VerifyPassword(string password, string hashedPassword)
        {
            var hashBytes = Convert.FromBase64String(hashedPassword);
            var salt = new byte[SaltSize];
            Array.Copy(hashBytes, 0, salt, 0, SaltSize);
            var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations);
            byte[] hash = pbkdf2.GetBytes(HashSize);
            for (int i = 0; i < HashSize; i++)
            {
                if (hashBytes[i + SaltSize] != hash[i]) return false;
            }
            return true;
        }

        public static void SetAuthCookie(User user, bool persist)
        {
            // Store user info in session for easy access
            HttpContext.Current.Session["CurrentUser"] = user;
            FormsAuthentication.SetAuthCookie(user.Email, persist);
        }

        public static void Logout()
        {
            HttpContext.Current.Session["CurrentUser"] = null;
            FormsAuthentication.SignOut();
        }

        public static User GetCurrentUser()
        {
            var user = HttpContext.Current.Session["CurrentUser"] as User;
            
            // Session recovery logic: If session is null but authenticated via cookie
            if (user == null && HttpContext.Current.User.Identity.IsAuthenticated)
            {
                string email = HttpContext.Current.User.Identity.Name;
                user = DbHelper.GetUserByEmail(email);
                if (user != null)
                {
                    HttpContext.Current.Session["CurrentUser"] = user;
                }
            }
            
            return user;
        }

        public static bool IsLoggedIn()
        {
            // Robust check: Cookie must be valid AND we must be able to resolve a user
            return HttpContext.Current.User.Identity.IsAuthenticated && GetCurrentUser() != null;
        }

        public static bool IsSeller()
        {
            var user = GetCurrentUser();
            return user != null && user.Role == UserRole.Seller;
        }
    }
}
