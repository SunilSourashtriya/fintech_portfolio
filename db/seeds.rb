# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

org1 = Organization.create!(name: 'Acme Corp', email: 'test@yopmail.com')
org2 = Organization.create!(name: 'Globex Inc', email: 'dummy@yopmail.com')

contact1 = Contact.create!(name: 'Alice Johnson', email: 'alice@yopmail.com', organization: org1)
contact2 = Contact.create!(name: 'Bob Smith', email: 'bob@yopmail.com', organization: org2)

Portfolio.create!(name: 'Growth Fund', balance: 10000, performance: 15, contact: contact1)
Portfolio.create!(name: 'Income Fund', balance: 5000, performance: -2, contact: contact1)
Portfolio.create!(name: 'Equity Fund', balance: 20000, performance: 8, contact: contact2)
Portfolio.create!(name: 'Bonds Fund', balance: 7500, performance: 3, contact: contact2)

EmailTemplate.create!(subject: 'Monthly Portfolio Digest', body: "Hello {Contact.name},\nYour organization: {Organization.name}\nBest portfolio: {Portfolio.best_performance}%\nWorst portfolio: {Portfolio.worst_performance}%")
EmailTemplate.create!(subject: 'Welcome Email', body: "Hi {Contact.name},\nWelcome to {Organization.name}!")
