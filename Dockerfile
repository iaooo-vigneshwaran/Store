# syntax=docker/dockerfile:1

FROM ruby:3.4.7

# Install system dependencies
RUN apt-get update -qq && apt-get install -y \
  build-essential \
  sqlite3 \
  libsqlite3-dev \
  nodejs \
  npm \
  git

# Enable yarn via corepack                                 
RUN corepack enable

WORKDIR /rails

# Install gems
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy app source
COPY . .

EXPOSE 3000

# Start Rails in development mode
CMD ["bin/rails", "server", "-b", "0.0.0.0"]
