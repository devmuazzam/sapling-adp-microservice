
FROM node:latest AS node_base

RUN echo "node:version" && node --version
RUN echo "npm:version" && npm --version

FROM ruby:2.3.1
ENV APP_HOME /rails-docker
# Installation of dependencies
RUN printf "deb http://archive.debian.org/debian/ jessie main\ndeb-src http://archive.debian.org/debian/ jessie main\ndeb http://security.debian.org jessie/updates main\ndeb-src http://security.debian.org jessie/updates main" > /etc/apt/sources.list
RUN apt-get install -y \
      # Needed for certain gems
         # Needed for postgres gem
    libpq-dev 

# Create a directory for our application
# and set it as the working directory

ENV BUNDLER_VERSION='2.2.15'
RUN gem install bundler --no-document -v '2.2.15'

RUN mkdir $APP_HOME
WORKDIR $APP_HOME

# Add our Gemfile and install gems
ADD Gemfile* $APP_HOME/
RUN gem install libv8 -v '7.3.492.27.1'
RUN bundle install
#RUN gem install therubyracer
# Copy over our application code
ADD . $APP_HOME
RUN gem list

# Run our app
#CMD RAILS_ENV=${RAILS_ENV} bundle exec rails db:create db:migrate db:seed && bundle exec rails s -p ${PORT} -b '0.0.0.0'