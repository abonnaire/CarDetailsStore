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
    /// Логика взаимодействия для OrdersAdminPage.xaml
    /// </summary>
    public partial class OrdersAdminPage : Page
    {
        public OrdersAdminPage()
        {
            InitializeComponent();
            LoadOrderList();
        }

        /// <summary>
        /// Метод для загрузки и вывода списка заказов в интерфейс
        /// </summary>
        private void LoadOrderList()
        {
            try
            {
                using (var dbContext = new CarDetailsStoreContext())
                {
                    var orders = (from OrderDetail in dbContext.OrderDetails
                                  join Product in dbContext.Products
                                       on OrderDetail.productId equals Product.id
                                  join Order in dbContext.Orders
                                       on OrderDetail.orderId equals Order.id
                                  join OrderStatus in dbContext.OrderStatuses
                                       on Order.statusId equals OrderStatus.id
                                  join PickupPoint in dbContext.PickupPoints
                                       on Order.pickupPointId equals PickupPoint.id
                                  select new
                                  {
                                      OrderDetail.id,
                                      Product.article,
                                      OrderStatus.status,
                                      PickupPoint.address,
                                      Order.orderDate,
                                      Order.deliveryDate
                                  }).ToList();

                    listOfOrders.ItemsSource = orders;
                    listOfOrders.SelectedValuePath = "id";
                }
            }
            catch
            {
                MessageBox.Show($"Ошибка загрузки базы данных.",
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BtnAddOrderClick(object sender, RoutedEventArgs e)
        {
            StaticObject.desktopFrame.Navigate(new AddOrderPage());
        }
    }
}
