-- Create database
CREATE DATABASE instagram_db;

-- Switch to it
USE instagram_db;

-- Example table (dim_account)
CREATE TABLE dim_account (
    account_id INT PRIMARY KEY,
    account_name VARCHAR(100),
    category VARCHAR(50),
    bio VARCHAR(500),
    verified_flag CHAR(1),
    followers_count INT,
    following_count INT,
    account_creation_date DATE,
    region VARCHAR(100),
    language VARCHAR(50),
    gender_focus VARCHAR(20),
    avg_post_frequency FLOAT
);

CREATE TABLE instagram_db.dim_post (
    post_id INT PRIMARY KEY,
    account_id INT,
    post_type VARCHAR(20),
    media_duration INT,
    filter_used VARCHAR(50),
    caption_length INT,
    promotion_flag CHAR(1),
    hashtags_used INT,
    mentions_count INT,
    post_url TEXT
);

-- dim_date
CREATE TABLE instagram_db.dim_date (
    date_id INT PRIMARY KEY,
    date DATE,
    day INT,
    month INT,
    quarter INT,
    year INT,
    weekday VARCHAR(15),
    is_weekend BOOLEAN
);

-- dim_location
CREATE TABLE instagram_db.dim_location (
    location_id INT PRIMARY KEY,
    country VARCHAR(100),
    state VARCHAR(100),
    city VARCHAR(100),
    latitude NUMERIC(10,6),
    longitude NUMERIC(10,6),
    timezone VARCHAR(100)
);

-- fact_instagram_engagement
CREATE TABLE instagram_db.fact_instagram_engagement (
    engagement_id INT PRIMARY KEY,
    post_id INT,
    account_id INT,
    date_id INT,
    location_id INT,
    likes INT,
    comments INT,
    shares INT,
    saves INT,
    reach INT,
    impressions INT,
    profile_visits INT,
    website_clicks INT,
    follows_from_post INT,
    unfollows_after_post INT,
    engagement_rate NUMERIC(5,2),
    click_through_rate NUMERIC(5,2),
    avg_view_time NUMERIC(6,2),
    completion_rate NUMERIC(5,2),
    ad_spend NUMERIC(10,2)
);

-- fact_story_engagement
CREATE TABLE instagram_db.fact_story_engagement (
    story_id INT PRIMARY KEY,
    account_id INT,
    date_id INT,
    location_id INT,
    impressions INT,
    reach INT,
    replies INT,
    shares INT,
    taps_forward INT,
    taps_back INT,
    exits INT,
    story_duration INT
);

select * from instagram_db.dim_account;

select * from instagram_db.fact_story_engagement;




