-- Seed data for Sales Intelligence Platform (Fixed UUID format)
-- Run this after creating the schema

-- Insert sample organizations
INSERT INTO organizations (id, name, domain, subscription_tier, contact_limit, api_call_limit) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'Acme Corp', 'acme.com', 'pro', 5000, 50000),
('550e8400-e29b-41d4-a716-446655440002', 'TechStart Inc', 'techstart.io', 'basic', 1000, 10000),
('550e8400-e29b-41d4-a716-446655440003', 'Global Solutions', 'globalsolutions.com', 'enterprise', 10000, 100000);

-- Insert sample users (password: 'password123' hashed with bcrypt)
INSERT INTO users (id, email, password_hash, first_name, last_name, role, organization_id, email_verified) VALUES
('660e8400-e29b-41d4-a716-446655440001', 'admin@acme.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4tbQJ8HqK2', 'John', 'Admin', 'admin', '550e8400-e29b-41d4-a716-446655440001', true),
('660e8400-e29b-41d4-a716-446655440002', 'sales@acme.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4tbQJ8HqK2', 'Sarah', 'Sales', 'sales_rep', '550e8400-e29b-41d4-a716-446655440001', true),
('660e8400-e29b-41d4-a716-446655440003', 'manager@techstart.io', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4tbQJ8HqK2', 'Mike', 'Manager', 'manager', '550e8400-e29b-41d4-a716-446655440002', true);

-- Insert sample companies
INSERT INTO companies (id, name, domain, industry, size, funding_stage, website, linkedin_url, organization_id) VALUES
('770e8400-e29b-41d4-a716-446655440001', 'Innovation Labs', 'innovationlabs.com', 'Technology', '50-200', 'Series B', 'https://innovationlabs.com', 'https://linkedin.com/company/innovationlabs', '550e8400-e29b-41d4-a716-446655440001'),
('770e8400-e29b-41d4-a716-446655440002', 'DataFlow Systems', 'dataflow.io', 'Software', '10-50', 'Series A', 'https://dataflow.io', 'https://linkedin.com/company/dataflow', '550e8400-e29b-41d4-a716-446655440001'),
('770e8400-e29b-41d4-a716-446655440003', 'CloudScale', 'cloudscale.com', 'Cloud Computing', '200-500', 'Series C', 'https://cloudscale.com', 'https://linkedin.com/company/cloudscale', '550e8400-e29b-41d4-a716-446655440001'),
('770e8400-e29b-41d4-a716-446655440004', 'StartupXYZ', 'startupxyz.com', 'SaaS', '5-10', 'Seed', 'https://startupxyz.com', 'https://linkedin.com/company/startupxyz', '550e8400-e29b-41d4-a716-446655440002'),
('770e8400-e29b-41d4-a716-446655440005', 'Enterprise Corp', 'enterprisecorp.com', 'Enterprise Software', '1000+', 'Public', 'https://enterprisecorp.com', 'https://linkedin.com/company/enterprisecorp', '550e8400-e29b-41d4-a716-446655440003');

-- Insert sample contacts
INSERT INTO contacts (id, first_name, last_name, email, phone, title, company_id, organization_id, grade, score, enrichment_status) VALUES
('880e8400-e29b-41d4-a716-446655440001', 'Alice', 'Johnson', 'alice.johnson@innovationlabs.com', '+1-555-0101', 'VP of Engineering', '770e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'A', 85, 'completed'),
('880e8400-e29b-41d4-a716-446655440002', 'Bob', 'Smith', 'bob.smith@dataflow.io', '+1-555-0102', 'CTO', '770e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'A', 92, 'completed'),
('880e8400-e29b-41d4-a716-446655440003', 'Carol', 'Davis', 'carol.davis@cloudscale.com', '+1-555-0103', 'VP of Sales', '770e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440001', 'B', 78, 'completed'),
('880e8400-e29b-41d4-a716-446655440004', 'David', 'Wilson', 'david.wilson@startupxyz.com', '+1-555-0104', 'Founder & CEO', '770e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440002', 'A', 95, 'completed'),
('880e8400-e29b-41d4-a716-446655440005', 'Eva', 'Brown', 'eva.brown@enterprisecorp.com', '+1-555-0105', 'SVP of Technology', '770e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440003', 'B', 82, 'completed'),
('880e8400-e29b-41d4-a716-446655440006', 'Frank', 'Miller', 'frank.miller@innovationlabs.com', '+1-555-0106', 'Product Manager', '770e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'C', 65, 'completed'),
('880e8400-e29b-41d4-a716-446655440007', 'Grace', 'Taylor', 'grace.taylor@dataflow.io', '+1-555-0107', 'Marketing Director', '770e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'B', 75, 'completed'),
('880e8400-e29b-41d4-a716-446655440008', 'Henry', 'Anderson', 'henry.anderson@cloudscale.com', '+1-555-0108', 'Engineering Manager', '770e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440001', 'C', 68, 'completed');

-- Insert sample signals
INSERT INTO signals (id, contact_id, company_id, signal_type, title, description, source, source_url, confidence_score, relevance_score, priority) VALUES
('990e8400-e29b-41d4-a716-446655440001', '880e8400-e29b-41d4-a716-446655440001', '770e8400-e29b-41d4-a716-446655440001', 'funding', 'Innovation Labs raises $25M Series B', 'Innovation Labs announced a $25M Series B funding round led by Tech Ventures', 'News API', 'https://techcrunch.com/2024/01/15/innovation-labs-series-b', 95, 90, 'high'),
('990e8400-e29b-41d4-a716-446655440002', '880e8400-e29b-41d4-a716-446655440002', '770e8400-e29b-41d4-a716-446655440002', 'hiring', 'DataFlow Systems hiring CTO', 'DataFlow Systems is actively recruiting for a CTO position', 'LinkedIn', 'https://linkedin.com/jobs/view/123456', 85, 80, 'medium'),
('990e8400-e29b-41d4-a716-446655440003', '880e8400-e29b-41d4-a716-446655440003', '770e8400-e29b-41d4-a716-446655440003', 'product_launch', 'CloudScale launches new AI platform', 'CloudScale announced the launch of their AI-powered cloud platform', 'Company Website', 'https://cloudscale.com/news/ai-platform-launch', 90, 85, 'high'),
('990e8400-e29b-41d4-a716-446655440004', '880e8400-e29b-41d4-a716-446655440004', '770e8400-e29b-41d4-a716-446655440004', 'funding', 'StartupXYZ secures $5M seed funding', 'StartupXYZ closed a $5M seed round to expand their SaaS platform', 'TechCrunch', 'https://techcrunch.com/2024/01/10/startupxyz-seed', 88, 92, 'high'),
('990e8400-e29b-41d4-a716-446655440005', '880e8400-e29b-41d4-a716-446655440005', '770e8400-e29b-41d4-a716-446655440005', 'leadership_change', 'Enterprise Corp appoints new SVP of Technology', 'Enterprise Corp announced the appointment of Eva Brown as SVP of Technology', 'Press Release', 'https://enterprisecorp.com/press/leadership-appointment', 95, 88, 'high');

-- Insert sample tasks
INSERT INTO tasks (id, contact_id, user_id, task_type, channel, title, description, priority, status, due_date) VALUES
('aa0e8400-e29b-41d4-a716-446655440001', '880e8400-e29b-41d4-a716-446655440001', '660e8400-e29b-41d4-a716-446655440002', 'linkedin_connection', 'linkedin', 'Connect with Alice Johnson', 'Send LinkedIn connection request to Alice Johnson at Innovation Labs', 'high', 'pending', NOW() + INTERVAL '1 day'),
('aa0e8400-e29b-41d4-a716-446655440002', '880e8400-e29b-41d4-a716-446655440002', '660e8400-e29b-41d4-a716-446655440002', 'email_outreach', 'email', 'Reach out to Bob Smith about CTO role', 'Send personalized email to Bob Smith about the CTO opportunity at DataFlow', 'high', 'pending', NOW() + INTERVAL '2 days'),
('aa0e8400-e29b-41d4-a716-446655440003', '880e8400-e29b-41d4-a716-446655440003', '660e8400-e29b-41d4-a716-446655440002', 'linkedin_engagement', 'linkedin', 'Engage with CloudScale AI launch', 'Comment on CloudScale AI platform launch post', 'medium', 'pending', NOW() + INTERVAL '3 days'),
('aa0e8400-e29b-41d4-a716-446655440004', '880e8400-e29b-41d4-a716-446655440004', '660e8400-e29b-41d4-a716-446655440003', 'email_outreach', 'email', 'Congratulate StartupXYZ on funding', 'Send congratulatory email to David Wilson about the seed funding', 'medium', 'pending', NOW() + INTERVAL '1 day'),
('aa0e8400-e29b-41d4-a716-446655440005', '880e8400-e29b-41d4-a716-446655440005', '660e8400-e29b-41d4-a716-446655440003', 'phone_call', 'phone', 'Call Eva Brown about new role', 'Schedule a call with Eva Brown to discuss her new SVP role', 'high', 'pending', NOW() + INTERVAL '2 days');

-- Insert sample messages
INSERT INTO messages (id, contact_id, user_id, task_id, channel, subject, content, personalization_level, status) VALUES
('bb0e8400-e29b-41d4-a716-446655440001', '880e8400-e29b-41d4-a716-446655440001', '660e8400-e29b-41d4-a716-446655440002', 'aa0e8400-e29b-41d4-a716-446655440001', 'linkedin', NULL, 'Hi Alice! I noticed Innovation Labs just raised a $25M Series B - congratulations! I''d love to connect and learn more about your engineering team''s growth plans. Would you be open to a quick chat about how we might help scale your infrastructure?', 'high', 'draft'),
('bb0e8400-e29b-41d4-a716-446655440002', '880e8400-e29b-41d4-a716-446655440002', '660e8400-e29b-41d4-a716-446655440002', 'aa0e8400-e29b-41d4-a716-446655440002', 'email', 'Quick question about your CTO search', 'Hi Bob,\n\nI saw that DataFlow Systems is looking for a CTO. Given your experience and the company''s growth trajectory, I thought you might be interested in exploring this opportunity.\n\nWould you be open to a 15-minute call to discuss the role and see if it aligns with your career goals?\n\nBest regards,\nSarah', 'medium', 'draft'),
('bb0e8400-e29b-41d4-a716-446655440003', '880e8400-e29b-41d4-a716-446655440003', '660e8400-e29b-41d4-a716-446655440002', 'aa0e8400-e29b-41d4-a716-446655440003', 'linkedin', NULL, 'Congratulations on the AI platform launch, Carol! This looks like a game-changer for cloud computing. I''d love to learn more about how you''re positioning this in the market.', 'medium', 'draft');

-- Insert sample activity feed
INSERT INTO activity_feed (id, organization_id, user_id, activity_type, title, description, metadata) VALUES
('cc0e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', '660e8400-e29b-41d4-a716-446655440002', 'contact_created', 'New contact added', 'Added Alice Johnson from Innovation Labs', '{"contact_id": "880e8400-e29b-41d4-a716-446655440001"}'),
('cc0e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', '660e8400-e29b-41d4-a716-446655440002', 'signal_detected', 'Signal detected', 'Funding signal detected for Innovation Labs', '{"signal_id": "990e8400-e29b-41d4-a716-446655440001"}'),
('cc0e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440001', '660e8400-e29b-41d4-a716-446655440002', 'task_created', 'Task created', 'Created LinkedIn connection task for Alice Johnson', '{"task_id": "aa0e8400-e29b-41d4-a716-446655440001"}');

-- Insert sample notifications
INSERT INTO notifications (id, user_id, type, title, message, metadata) VALUES
('dd0e8400-e29b-41d4-a716-446655440001', '660e8400-e29b-41d4-a716-446655440002', 'signal_alert', 'High-priority signal detected', 'New funding signal for Innovation Labs - Alice Johnson', '{"signal_id": "990e8400-e29b-41d4-a716-446655440001"}'),
('dd0e8400-e29b-41d4-a716-446655440002', '660e8400-e29b-41d4-a716-446655440002', 'task_reminder', 'Task due soon', 'LinkedIn connection task for Alice Johnson is due tomorrow', '{"task_id": "aa0e8400-e29b-41d4-a716-446655440001"}'),
('dd0e8400-e29b-41d4-a716-446655440003', '660e8400-e29b-41d4-a716-446655440003', 'contact_assigned', 'New contact assigned', 'David Wilson from StartupXYZ has been assigned to you', '{"contact_id": "880e8400-e29b-41d4-a716-446655440004"}');

-- Insert sample help articles
INSERT INTO help_articles (id, title, slug, content, category, tags) VALUES
('ee0e8400-e29b-41d4-a716-446655440001', 'Getting Started with Sales Intelligence', 'getting-started', 'Welcome to Sales Intelligence Platform! This guide will help you get started with the basics...', 'onboarding', ARRAY['beginner', 'setup', 'tutorial']),
('ee0e8400-e29b-41d4-a716-446655440002', 'Understanding Contact Scoring', 'contact-scoring', 'Learn how our AI-powered scoring system works and how to interpret contact grades...', 'features', ARRAY['scoring', 'ai', 'contacts']),
('ee0e8400-e29b-41d4-a716-446655440003', 'Creating Effective Outreach Messages', 'effective-messages', 'Tips and best practices for creating personalized outreach messages that convert...', 'best-practices', ARRAY['messaging', 'outreach', 'personalization']);

-- Insert sample feature flags
INSERT INTO feature_flags (id, name, description, is_enabled, rollout_percentage, conditions) VALUES
('ff0e8400-e29b-41d4-a716-446655440001', 'ai_message_generation', 'Enable AI-powered message generation', true, 100, '{}'),
('ff0e8400-e29b-41d4-a716-446655440002', 'advanced_analytics', 'Enable advanced analytics dashboard', true, 50, '{"subscription_tier": ["pro", "enterprise"]}'),
('ff0e8400-e29b-41d4-a716-446655440003', 'crm_integrations', 'Enable CRM integrations', false, 0, '{"subscription_tier": ["enterprise"]}');

-- Insert sample onboarding steps (using uuid_generate_v4() for proper UUIDs)
INSERT INTO onboarding_steps (id, step_key, title, description, order_index, is_required) VALUES
(uuid_generate_v4(), 'welcome', 'Welcome to Sales Intelligence', 'Get started with your sales intelligence journey', 1, true),
(uuid_generate_v4(), 'upload_contacts', 'Upload Your First Contacts', 'Import your contact list to get started', 2, true),
(uuid_generate_v4(), 'enrich_data', 'Enrich Your Data', 'Let our AI enrich your contact data', 3, true),
(uuid_generate_v4(), 'detect_signals', 'Monitor Signals', 'Set up signal detection for your contacts', 4, false),
(uuid_generate_v4(), 'create_tasks', 'Generate Tasks', 'Create your first outreach tasks', 5, false);

-- Insert sample user onboarding progress (using uuid_generate_v4() for proper UUIDs)
INSERT INTO user_onboarding (id, user_id, current_step, completed_steps, skipped_steps) VALUES
(uuid_generate_v4(), '660e8400-e29b-41d4-a716-446655440002', 'detect_signals', '["welcome", "upload_contacts", "enrich_data"]', '[]'),
(uuid_generate_v4(), '660e8400-e29b-41d4-a716-446655440003', 'welcome', '[]', '[]');
