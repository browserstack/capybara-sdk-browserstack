RSpec.describe 'BrowserStack Local', type: :feature do
  it 'opens a page served through the Local tunnel' do
    visit 'http://bs-local.com:45454'
    expect(page).to have_title(/BrowserStack Local/)
  end
end
