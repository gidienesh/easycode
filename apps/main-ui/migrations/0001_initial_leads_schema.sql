-- Leads Table
CREATE TABLE IF NOT EXISTS leads (
    id TEXT PRIMARY KEY DEFAULT (lower(hex(randomblob(4))) || '-' || lower(hex(randomblob(2))) || '-4' || substr(lower(hex(randomblob(2))),2) || '-' || substr('89ab',abs(random()) % 4 + 1, 1) || substr(lower(hex(randomblob(2))),2) || '-' || lower(hex(randomblob(6)))),
    tenant_id TEXT NOT NULL,
    first_name TEXT,
    last_name TEXT NOT NULL,
    email TEXT,
    phone TEXT,
    company_name TEXT,
    status TEXT NOT NULL DEFAULT 'new', -- new, contacted, qualified, converted, lost
    lead_source TEXT NOT NULL DEFAULT 'manual_entry', -- web_form, manual_entry, import, internal_employee_referral
    assigned_to_user_id TEXT,
    
    -- Stema referral enhancements
    referred_by_employee_id TEXT,
    referral_details TEXT,
    
    -- Other common lead fields
    value DECIMAL(15,2),
    expected_close_date TEXT, -- Stored as ISO8601 string in SQLite
    
    created_at INTEGER DEFAULT (strftime('%s', 'now')), -- Stored as timestamp
    updated_at INTEGER DEFAULT (strftime('%s', 'now'))
);

-- Indexes for Leads
CREATE INDEX IF NOT EXISTS idx_leads_tenant ON leads(tenant_id);
CREATE INDEX IF NOT EXISTS idx_leads_status ON leads(status);
CREATE INDEX IF NOT EXISTS idx_leads_assigned_to ON leads(assigned_to_user_id);
CREATE INDEX IF NOT EXISTS idx_leads_email ON leads(email);
