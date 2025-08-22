-- Supabase Database Setup Script
-- Run this in your Supabase SQL Editor to create all required tables

-- Create SEO settings table
CREATE TABLE IF NOT EXISTS seo_settings (
    id INTEGER PRIMARY KEY DEFAULT 1,
    content JSONB NOT NULL DEFAULT '{}',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    CONSTRAINT only_one_row CHECK (id = 1)
);

-- Create hero section table
CREATE TABLE IF NOT EXISTS hero_section (
    id INTEGER PRIMARY KEY DEFAULT 1,
    content JSONB NOT NULL DEFAULT '{}',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    CONSTRAINT only_one_row CHECK (id = 1)
);

-- Create why choose section table
CREATE TABLE IF NOT EXISTS why_choose_section (
    id INTEGER PRIMARY KEY DEFAULT 1,
    content JSONB NOT NULL DEFAULT '{}',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    CONSTRAINT only_one_row CHECK (id = 1)
);

-- Create product gallery table
CREATE TABLE IF NOT EXISTS product_gallery (
    id INTEGER PRIMARY KEY DEFAULT 1,
    content JSONB NOT NULL DEFAULT '{}',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    CONSTRAINT only_one_row CHECK (id = 1)
);

-- Create trust section table
CREATE TABLE IF NOT EXISTS trust_section (
    id INTEGER PRIMARY KEY DEFAULT 1,
    content JSONB NOT NULL DEFAULT '{}',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    CONSTRAINT only_one_row CHECK (id = 1)
);

-- Create customer reviews table
CREATE TABLE IF NOT EXISTS customer_reviews (
    id INTEGER PRIMARY KEY DEFAULT 1,
    content JSONB NOT NULL DEFAULT '{}',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    CONSTRAINT only_one_row CHECK (id = 1)
);

-- Create offer pricing table
CREATE TABLE IF NOT EXISTS offer_pricing (
    id INTEGER PRIMARY KEY DEFAULT 1,
    content JSONB NOT NULL DEFAULT '{}',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    CONSTRAINT only_one_row CHECK (id = 1)
);

-- Create footer table
CREATE TABLE IF NOT EXISTS footer (
    id INTEGER PRIMARY KEY DEFAULT 1,
    content JSONB NOT NULL DEFAULT '{}',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    CONSTRAINT only_one_row CHECK (id = 1)
);

-- Create product popup table
CREATE TABLE IF NOT EXISTS product_popup (
    id INTEGER PRIMARY KEY DEFAULT 1,
    content JSONB NOT NULL DEFAULT '{}',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    CONSTRAINT only_one_row CHECK (id = 1)
);

-- Create exit intent popup table
CREATE TABLE IF NOT EXISTS exit_intent_popup (
    id INTEGER PRIMARY KEY DEFAULT 1,
    content JSONB NOT NULL DEFAULT '{}',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    CONSTRAINT only_one_row CHECK (id = 1)
);

-- Create email subscriptions table
CREATE TABLE IF NOT EXISTS email_subscriptions (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    subscribed_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    is_active BOOLEAN DEFAULT true
);

-- Enable RLS on all tables
ALTER TABLE seo_settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE hero_section ENABLE ROW LEVEL SECURITY;
ALTER TABLE why_choose_section ENABLE ROW LEVEL SECURITY;
ALTER TABLE product_gallery ENABLE ROW LEVEL SECURITY;
ALTER TABLE trust_section ENABLE ROW LEVEL SECURITY;
ALTER TABLE customer_reviews ENABLE ROW LEVEL SECURITY;
ALTER TABLE offer_pricing ENABLE ROW LEVEL SECURITY;
ALTER TABLE footer ENABLE ROW LEVEL SECURITY;
ALTER TABLE product_popup ENABLE ROW LEVEL SECURITY;
ALTER TABLE exit_intent_popup ENABLE ROW LEVEL SECURITY;
ALTER TABLE email_subscriptions ENABLE ROW LEVEL SECURITY;

-- Create policies for admin access (allow all operations)
CREATE POLICY "Allow all operations" ON seo_settings FOR ALL USING (true);
CREATE POLICY "Allow all operations" ON hero_section FOR ALL USING (true);
CREATE POLICY "Allow all operations" ON why_choose_section FOR ALL USING (true);
CREATE POLICY "Allow all operations" ON product_gallery FOR ALL USING (true);
CREATE POLICY "Allow all operations" ON trust_section FOR ALL USING (true);
CREATE POLICY "Allow all operations" ON customer_reviews FOR ALL USING (true);
CREATE POLICY "Allow all operations" ON offer_pricing FOR ALL USING (true);
CREATE POLICY "Allow all operations" ON footer FOR ALL USING (true);
CREATE POLICY "Allow all operations" ON product_popup FOR ALL USING (true);
CREATE POLICY "Allow all operations" ON exit_intent_popup FOR ALL USING (true);
CREATE POLICY "Allow all operations" ON email_subscriptions FOR ALL USING (true);

-- Create functions to update timestamps
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers for timestamp updates
CREATE TRIGGER update_seo_settings_updated_at BEFORE UPDATE ON seo_settings FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_hero_section_updated_at BEFORE UPDATE ON hero_section FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_why_choose_section_updated_at BEFORE UPDATE ON why_choose_section FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_product_gallery_updated_at BEFORE UPDATE ON product_gallery FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_trust_section_updated_at BEFORE UPDATE ON trust_section FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_customer_reviews_updated_at BEFORE UPDATE ON customer_reviews FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_offer_pricing_updated_at BEFORE UPDATE ON offer_pricing FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_footer_updated_at BEFORE UPDATE ON footer FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_product_popup_updated_at BEFORE UPDATE ON product_popup FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_exit_intent_popup_updated_at BEFORE UPDATE ON exit_intent_popup FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Insert default data for each section (optional)
INSERT INTO seo_settings (id, content) VALUES (1, '{}') ON CONFLICT (id) DO NOTHING;
INSERT INTO hero_section (id, content) VALUES (1, '{}') ON CONFLICT (id) DO NOTHING;
INSERT INTO why_choose_section (id, content) VALUES (1, '{}') ON CONFLICT (id) DO NOTHING;
INSERT INTO product_gallery (id, content) VALUES (1, '{}') ON CONFLICT (id) DO NOTHING;
INSERT INTO trust_section (id, content) VALUES (1, '{}') ON CONFLICT (id) DO NOTHING;
INSERT INTO customer_reviews (id, content) VALUES (1, '{}') ON CONFLICT (id) DO NOTHING;
INSERT INTO offer_pricing (id, content) VALUES (1, '{}') ON CONFLICT (id) DO NOTHING;
INSERT INTO footer (id, content) VALUES (1, '{}') ON CONFLICT (id) DO NOTHING;
INSERT INTO product_popup (id, content) VALUES (1, '{}') ON CONFLICT (id) DO NOTHING;
INSERT INTO exit_intent_popup (id, content) VALUES (1, '{}') ON CONFLICT (id) DO NOTHING;
