# Showdrop Coding Take Home Exercise

The **Mini Showdrop** is a Ruby on Rails application for managing campaigns (for one product), creating discount codes for users entering their email address, and supporting user authentication via Devise for employees to be able to create new campaigns.

---

## Table of Contents

1. [Summary](#summary)
2. [Project Walkthrough](#project-walkthrough)
3. [DEMO](#demo)
4. [Setup Instructions](#setup-instructions)

---

## Summary

This application allows users to:
- View a list of campaigns (products to sample).
- Create new campaigns if logged in.
- Get one discount code per campaign per user (validated by the uniqueness of their email).
- Manage campaigns (edit and delete).
- Use modals for actions like creating campaigns.

Key technologies used:
- Ruby on Rails
- Tailwind CSS for styling
- JavaScript
- HTML
- CSS
- RSpec for testing
- Devise for user authentication

---

## Project Walkthrough
For this project, and as I interpreted the assignment, I decided to create four models: `Campaign`, `DiscountCode`, `Customer`, `User`.

The `User` model is for employees to be able to create a user account to log in and be able to create campaigns.

The `Campaign` model is basically a product sample that users can try out by entering their email. I have decided to limit one sample per customer (unique email address). In order to create a `Campaign`, an employee must have logged in to see the form and for simplicity I would just enter the picture address as the photo for this sample Mini Showdrop.

The `Customer` model is just a model to store the emails of the customers. I have kept it simple rather than having multiple `User` roles just for this assessment.

A `Campaign` can have multiple `DiscountCode`s but a `Customer` can only have one `DiscountCode` per `Campaign`, but can have `DiscountCode`s for all products.

For demo purposes I have created a couple of test files with some simple [`CampaignController` tests](https://github.com/tin2294/showdrop-assessment/blob/main/spec/controllers/campaigns_controller_spec.rb) and a [feature test for the `Index` page](https://github.com/tin2294/showdrop-assessment/blob/main/spec/features/campaigns_index_spec.rb). These have also been incorporated into GitHub Actions.

## DEMO
In [this video](https://www.loom.com/share/da5f77720bda4f37bb5a78e3517d7a08?sid=5239dd0c-413c-4f8d-8bbc-f0c015c3e98e), I walk you through the app.

## Setup Instructions

To set up the application on your local machine, follow these steps:

### 1. Clone the repository

```
git clone https://github.com/tin2294/showdrop-assessment
cd mini-showdrop
```

### 2. Install dependencies
Make sure you have Ruby and Node.js installed. You can check by running:
```
ruby -v
node -v
```

Install Ruby dependencies:
```
bundle install
```

Install JavaScript dependencies:
```
yarn install
```

### 3. Set up the database
Set up the database by creating and migrating the schema:
```
bundle exec rake db:create
bundle exec rake db:schema:load
```

Seed the database:
```
bundle exec rake db:seed
```

### 4. Start the Rails server
Start the development server:

```
rails server
```
Visit http://localhost:3000 in your browser.

### 5. Run tests
Run the RSpec tests to make sure everything is set up correctly:
```
bundle exec rspec
```

## Some areas of improvement
- [] Production environment setup
- [] More comprehensive testing
- [] Edit and Destroy actions
- [] Refactoring
- [] Responsiveness