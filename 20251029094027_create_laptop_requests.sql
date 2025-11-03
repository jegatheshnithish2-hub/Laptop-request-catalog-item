/*
  # Laptop Request Catalog System

  1. New Tables
    - `laptop_requests`
      - `id` (uuid, primary key) - Unique identifier for each request
      - `requester_name` (text) - Name of the person requesting the laptop
      - `requester_email` (text) - Email address of the requester
      - `department` (text) - Department/team of the requester
      - `laptop_type` (text) - Type of laptop requested (e.g., MacBook Pro, Dell XPS, ThinkPad)
      - `specifications` (text) - Additional specifications or requirements
      - `justification` (text) - Business justification for the request
      - `status` (text) - Current status (pending, approved, rejected, ordered, delivered)
      - `priority` (text) - Priority level (low, medium, high, urgent)
      - `created_at` (timestamptz) - Timestamp when request was created
      - `updated_at` (timestamptz) - Timestamp when request was last updated
      - `notes` (text) - Additional notes or comments

  2. Security
    - Enable RLS on `laptop_requests` table
    - Add policy for anyone to create requests
    - Add policy for anyone to view all requests (for catalog browsing)
*/

CREATE TABLE IF NOT EXISTS laptop_requests (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  requester_name text NOT NULL,
  requester_email text NOT NULL,
  department text NOT NULL,
  laptop_type text NOT NULL,
  specifications text DEFAULT '',
  justification text NOT NULL,
  status text DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected', 'ordered', 'delivered')),
  priority text DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high', 'urgent')),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  notes text DEFAULT ''
);

ALTER TABLE laptop_requests ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can create laptop requests"
  ON laptop_requests
  FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

CREATE POLICY "Anyone can view laptop requests"
  ON laptop_requests
  FOR SELECT
  TO anon, authenticated
  USING (true);

CREATE POLICY "Anyone can update laptop requests"
  ON laptop_requests
  FOR UPDATE
  TO anon, authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Anyone can delete laptop requests"
  ON laptop_requests
  FOR DELETE
  TO anon, authenticated
  USING (true);