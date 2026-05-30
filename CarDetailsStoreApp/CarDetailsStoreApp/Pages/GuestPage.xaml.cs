using CarDetailsStoreApp.Data;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;
using System.Runtime.Remoting.Contexts;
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
    /// Логика взаимодействия для GuestPage.xaml
    /// </summary>
    public partial class GuestPage : Page
    {
        public GuestPage()
        {
            InitializeComponent();
            LoadProductList();
        }

        /// <summary>
        /// Метод для загрузки и вывода списка товаров в интерфейс
        /// </summary>
        private void LoadProductList()
        {
            try
            {
                using (var dbContext = new CarDetailsStoreContext())
                {
                    var products = (from Product in dbContext.Products
                                    join Category in dbContext.Categories
                                        on Product.categoryId equals Category.id
                                    join Manufacturer in dbContext.Manufacturers
                                        on Product.manufacturerId equals Manufacturer.id
                                    join Supplier in dbContext.Suppliers
                                        on Product.supplierId equals Supplier.id
                                    join Unit in dbContext.Units
                                        on Product.unitId equals Unit.id
                                    select new
                                    {
                                        Product.id,
                                        Category.categoryName,
                                        Product.productName,
                                        Product.description,
                                        Manufacturer.manufacturerName,
                                        Supplier.supplierName,
                                        Product.price,
                                        Product.discountPrice,
                                        Unit.unitName,
                                        Product.quantity,
                                        Product.discount
                                    }).ToList();

                    listOfProducts.ItemsSource = products;
                    listOfProducts.SelectedValuePath = "id";
                }
            }
            catch
            {
                MessageBox.Show($"Ошибка загрузки базы данных.",
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
    }
}
