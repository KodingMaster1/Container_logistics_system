import { createClient } from '@supabase/supabase-js'
import { createBrowserClient } from '@supabase/ssr'

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL!
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!

// Client-side Supabase client
export const supabase = createBrowserClient(supabaseUrl, supabaseAnonKey)

// Server-side Supabase client
export const createServerClient = () => {
  return createClient(supabaseUrl, supabaseAnonKey)
}

// Database types (you can generate these from your Supabase schema)
export interface Database {
  public: {
    Tables: {
      containers: {
        Row: {
          id: string
          container_number: string
          status: 'available' | 'in_transit' | 'delivered' | 'maintenance'
          location: string
          destination: string
          driver_id: string | null
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          container_number: string
          status?: 'available' | 'in_transit' | 'delivered' | 'maintenance'
          location: string
          destination: string
          driver_id?: string | null
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          container_number?: string
          status?: 'available' | 'in_transit' | 'delivered' | 'maintenance'
          location?: string
          destination?: string
          driver_id?: string | null
          created_at?: string
          updated_at?: string
        }
      }
      drivers: {
        Row: {
          id: string
          name: string
          email: string
          phone: string
          license_number: string
          status: 'available' | 'on_delivery' | 'off_duty'
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          name: string
          email: string
          phone: string
          license_number: string
          status?: 'available' | 'on_delivery' | 'off_duty'
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          name?: string
          email?: string
          phone?: string
          license_number?: string
          status?: 'available' | 'on_delivery' | 'off_duty'
          created_at?: string
          updated_at?: string
        }
      }
      deliveries: {
        Row: {
          id: string
          container_id: string
          driver_id: string
          pickup_location: string
          delivery_location: string
          scheduled_pickup: string
          scheduled_delivery: string
          status: 'scheduled' | 'in_transit' | 'delivered' | 'cancelled'
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          container_id: string
          driver_id: string
          pickup_location: string
          delivery_location: string
          scheduled_pickup: string
          scheduled_delivery: string
          status?: 'scheduled' | 'in_transit' | 'delivered' | 'cancelled'
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          container_id?: string
          driver_id?: string
          pickup_location?: string
          delivery_location?: string
          scheduled_pickup?: string
          scheduled_delivery?: string
          status?: 'scheduled' | 'in_transit' | 'delivered' | 'cancelled'
          created_at?: string
          updated_at?: string
        }
      }
    }
  }
} 