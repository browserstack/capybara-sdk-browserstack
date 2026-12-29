RSpec.describe 'BStack demo shopping flow', type: :feature do
  it 'adds a product to the cart' do
    visit 'https://bstackdemo.com/'

    product_on_page = find(:xpath, '//*[@id="1"]/p').text
    find(:xpath, '//*[@id="1"]/div[4]').click
    expect(page).to have_css('.float-cart__content')

    product_in_cart = find(:xpath, '//*[@id="__next"]/div/div/div[2]/div[2]/div[2]/div/div[3]/p[1]').text
    expect(product_in_cart).to eq(product_on_page)
  end
end
