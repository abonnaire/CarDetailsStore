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
    /// Логика взаимодействия для AddProductPage.xaml
    /// </summary>
    public partial class AddProductPage : Page
    {
        CarDetailsStoreContext dbContext;
        public AddProductPage()
        {
            InitializeComponent();
            dbContext = new CarDetailsStoreContext();
            LoadProductData();
        }

        /// <summary>
        /// Метод для загрузки данных в формы ComboBox
        /// </summary>
        private void LoadProductData()
        {
            cbCategoryName.ItemsSource = dbContext.Categories.ToList();
            cbCategoryName.DisplayMemberPath = "categoryName";
            cbCategoryName.SelectedValuePath = "id";

            cbManufacturerName.ItemsSource = dbContext.Manufacturers.ToList();
            cbManufacturerName.DisplayMemberPath = "manufacturerName";
            cbManufacturerName.SelectedValuePath = "id";

            cbSupplierName.ItemsSource = dbContext.Suppliers.ToList();
            cbSupplierName.DisplayMemberPath = "supplierName";
            cbSupplierName.SelectedValuePath = "id";

            cbUnit.ItemsSource = dbContext.Units.ToList();
            cbUnit.DisplayMemberPath = "unitName";
            cbUnit.SelectedValuePath = "id";
        }

        /// <summary>
        /// Метод для добавления нового товара
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        private void BtnAddProductClick(object sender, RoutedEventArgs e)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(tbArticle.Text))
                {
                    throw new Exception("Артикул товара не может быть пустым!");
                }
                if (string.IsNullOrWhiteSpace(tbProductName.Text))
                {
                    throw new Exception("Наименование товара не может быть пустым!");
                }
                if (string.IsNullOrWhiteSpace(tbDescription.Text))
                {
                    throw new Exception("Описание товара не может быть пустым!");
                }
                if (cbCategoryName.SelectedValue == null)
                {
                    throw new Exception("Выберите категорию товара!");
                }
                if (cbManufacturerName.SelectedValue == null)
                {
                    throw new Exception("Выберите производителя товара!");
                }
                if (cbSupplierName.SelectedValue == null)
                {
                    throw new Exception("Выберите поставщика товара!");
                }
                if (cbUnit.SelectedValue == null)
                {
                    throw new Exception("Выберите единицу измерения!");
                }
                if (!double.TryParse(tbPrice.Text, out double price) || price <= 0)
                {
                    throw new Exception("Цена должна быть положительным числом!");
                }
                if (!int.TryParse(tbQuantity.Text, out int quantity) || quantity < 0)
                {
                    throw new Exception("Количество не может быть отрицательным числом!");
                }
                if (!double.TryParse(tbDiscount.Text, out double discount) || discount < 0 || discount > 100)
                {
                    throw new Exception("Скидка должна быть от 0 до 100%!");
                }

                var newProduct = new Product()
                {
                    article = tbArticle.Text.Trim(),
                    productName = tbProductName.Text.Trim(),
                    description = tbDescription.Text.Trim(),
                    categoryId = Convert.ToInt32(cbCategoryName.SelectedValue),
                    manufacturerId = Convert.ToInt32(cbManufacturerName.SelectedValue),
                    supplierId = Convert.ToInt32(cbSupplierName.SelectedValue),
                    unitId = Convert.ToInt32(cbUnit.SelectedValue),
                    price = price,
                    quantity = quantity,
                    discount = discount,
                };

                dbContext.Products.Add(newProduct);
                dbContext.SaveChanges();

                MessageBox.Show($"Новый товар успешно добавлен!", 
                    "Успех", MessageBoxButton.OK, MessageBoxImage.Information);

                tbArticle.Text = string.Empty;
                tbProductName.Text = string.Empty;
                tbDescription.Text = string.Empty;
                cbCategoryName.Text = string.Empty;
                cbManufacturerName.Text = string.Empty;
                cbSupplierName.Text = string.Empty;
                cbUnit.Text = string.Empty;
                tbPrice.Text = string.Empty;
                tbQuantity.Text = string.Empty;
                tbDiscount.Text = string.Empty;

                StaticObject.desktopFrame.Navigate(new AdminPage());

            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка: {ex.Message}", 
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
    }
}
