using CarDetailsStoreApp.Codes;
using CarDetailsStoreApp.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;

namespace CarDetailsStoreApp.Pages
{
    /// <summary>
    /// Логика взаимодействия для AuthorizationPage.xaml
    /// </summary>
    public partial class AuthorizationPage : Page
    {
        public AuthorizationPage()
        {
            InitializeComponent();
        }

        private void BtnLoginClick(object sender, RoutedEventArgs e)
        {
            try
            {
                if (string.IsNullOrEmpty(tbLogin.Text))
                {
                    MessageBox.Show($"Вы не ввели логин!");
                    tbLogin.Focus();
                    return;
                }
                if (string.IsNullOrEmpty(tbPassword.Text))
                {
                    MessageBox.Show($"Вы не ввели пароль!");
                    tbPassword.Focus();
                    return;
                }

                using (var dbContext = new CarDetailsStoreContext())
                {
                    User user = dbContext.Users.Where(u => u.login == tbLogin.Text).FirstOrDefault();
                    if (user == null)
                    {
                        MessageBox.Show($"Такого логина нет в системе.", 
                            "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                    }
                    else if (user.password.Trim() == tbPassword.Text)
                    {
                        StaticObject.user = user;
                        StaticObject.userFullname.Text = user.fullname;
                        if (dbContext.UserRoles.Find(user.roleId).id == 1)
                        {
                            StaticObject.desktopFrame.Navigate(new AdminPage());
                        }
                        else if (dbContext.UserRoles.Find(user.roleId).id == 2)
                        {
                            StaticObject.desktopFrame.Navigate(new ManagerPage());
                        }
                        else if (dbContext.UserRoles.Find(user.roleId).id == 3)
                        {
                            StaticObject.desktopFrame.Navigate(new ClientPage());
                        }    
                    }
                    else
                    {
                        MessageBox.Show($"Неверный паролью Проверьте ввод.", 
                            "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                    }
                }
            }
            catch
            {
                MessageBox.Show($"Ошибка обработки введенных данных.", 
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BtnGuestLoginClick(object sender, RoutedEventArgs e)
        {
            StaticObject.userFullname.Text = "Гость";
            StaticObject.desktopFrame.Navigate(new GuestPage());
        }
    }
}
