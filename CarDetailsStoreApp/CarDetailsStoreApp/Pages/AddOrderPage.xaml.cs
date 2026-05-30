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
    /// Логика взаимодействия для AddOrderPage.xaml
    /// </summary>
    public partial class AddOrderPage : Page
    {
        CarDetailsStoreContext dbContext;
        public AddOrderPage()
        {
            InitializeComponent();
            dbContext = new CarDetailsStoreContext();
            LoadOrderData();
        }

        /// <summary>
        /// Метод для зашрузки данных в формы ComboBox
        /// </summary>
        private void LoadOrderData()
        {
            cbArticle.ItemsSource = dbContext.Products.ToList();
            cbArticle.DisplayMemberPath = "article";
            cbArticle.SelectedValuePath = "id";

            cbStatus.ItemsSource = dbContext.OrderStatuses.ToList();
            cbStatus.DisplayMemberPath = "status";
            cbStatus.SelectedValuePath = "id";

            cbPickupPoint.ItemsSource = dbContext.PickupPoints.ToList();
            cbPickupPoint.DisplayMemberPath = "address";
            cbPickupPoint.SelectedValuePath = "id";
        }

        /// <summary>
        /// Метод для добавления нового заказа
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        private void BtnAddOrderClick(object sender, RoutedEventArgs e)
        {
            try
            {
                if (cbArticle.SelectedValue == null)
                {
                    throw new Exception("Выберите артикул для заказа!");
                }
                if (cbStatus.SelectedValue == null)
                {
                    throw new Exception("Выберите статус для заказа!");
                }
                if (cbPickupPoint.SelectedValue == null)
                {
                    throw new Exception("Выберите пункт выдачи для заказа!");
                }
                if (dpOrderDate.SelectedDate == null)
                {
                    throw new Exception("Выберите дату заказа!");
                }
                if (dpDeliveryDate.SelectedDate == null)
                {
                    throw new Exception("Выберите дату выдачи!");
                }

                var newOrder = new Order()
                {
                    statusId = Convert.ToInt32(cbStatus.SelectedValue),
                    pickupPointId = Convert.ToInt32(cbPickupPoint.SelectedValue),
                    orderDate = dpOrderDate.SelectedDate,
                    deliveryDate = dpDeliveryDate.SelectedDate
                };

                dbContext.Orders.Add(newOrder);
                dbContext.SaveChanges();

                var newOrderDetail = new OrderDetail()
                {
                    productId = Convert.ToInt32(cbArticle.SelectedValue),
                    orderId = newOrder.id
                };

                dbContext.OrderDetails.Add(newOrderDetail);
                dbContext.SaveChanges();

                MessageBox.Show($"Новый заказ успешно добавлен!", 
                    "Успех", MessageBoxButton.OK, MessageBoxImage.Information);

                cbArticle.Text = string.Empty;
                cbStatus.Text = string.Empty;
                cbPickupPoint.Text = string.Empty;
                dpOrderDate.Text = string.Empty;
                dpDeliveryDate.Text = string.Empty;

                StaticObject.desktopFrame.Navigate(new OrdersAdminPage());
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка: {ex.Message}", 
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
    }
}
