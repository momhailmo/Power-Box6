# Database Setup Instructions

## Quick Setup

Your Supabase environment variables are now configured. To enable full admin panel functionality, you need to create the required database tables.

### Step 1: Access Supabase SQL Editor

1. Go to your Supabase project: https://mylaafierzsaabrmhcml.supabase.co
2. Navigate to the SQL Editor (left sidebar)

### Step 2: Run the Setup Script

Copy and paste the contents of `supabase-setup.sql` into the SQL Editor and run it. This will create all required tables.

### Step 3: Verify Setup

After running the script, your admin panel will:

✅ **Save changes to database** - All form submissions will persist to Supabase
✅ **Real-time updates** - Changes appear instantly across all open browser tabs  
✅ **Live frontend sync** - Frontend displays updated content immediately
✅ **Data persistence** - No more default/fallback values

## What's Included

The setup creates these tables with real-time capabilities:

- `hero_section` - Main hero content and CTAs
- `why_choose_section` - Features and benefits
- `product_gallery` - Product images and descriptions
- `trust_section` - Trust indicators
- `customer_reviews` - Testimonials and ratings
- `offer_pricing` - Pricing and special offers
- `footer` - Social media links
- `seo_settings` - Meta tags and tracking codes
- `product_popup` - Product modal content
- `exit_intent_popup` - Exit intent popup content
- `email_subscriptions` - Email collection

## Real-Time Features

✨ **Instant sync** - Changes appear immediately across all devices
✨ **Live status indicator** - See connection and sync status in admin header
✨ **Conflict-free updates** - Proper handling of concurrent edits
✨ **Offline support** - Graceful degradation when offline

## Troubleshooting

If you see "Database tables not set up yet" errors:

1. Ensure you've run the SQL setup script
2. Check your Supabase project permissions
3. Verify the environment variables are correct

## Support

The admin panel will work with default data until tables are created. Once setup is complete, all changes will be saved and synced in real-time.
