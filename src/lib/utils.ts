import { type ClassValue, clsx } from "clsx"
import { twMerge } from "tailwind-merge"

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs))
}

export function formatDate(date: string | Date) {
  return new Date(date).toLocaleDateString('en-US', {
    year: 'numeric',
    month: 'short',
    day: 'numeric',
  })
}

export function formatDateTime(date: string | Date) {
  return new Date(date).toLocaleString('en-US', {
    year: 'numeric',
    month: 'short',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
  })
}

export function generateContainerNumber() {
  const prefix = 'CTN'
  const timestamp = Date.now().toString().slice(-6)
  const random = Math.random().toString(36).substring(2, 5).toUpperCase()
  return `${prefix}-${timestamp}-${random}`
}

export function getStatusColor(status: string) {
  switch (status) {
    case 'available':
    case 'delivered':
      return 'text-green-600 bg-green-100'
    case 'in_transit':
    case 'on_delivery':
      return 'text-blue-600 bg-blue-100'
    case 'maintenance':
    case 'off_duty':
      return 'text-yellow-600 bg-yellow-100'
    case 'scheduled':
      return 'text-purple-600 bg-purple-100'
    case 'cancelled':
      return 'text-red-600 bg-red-100'
    default:
      return 'text-gray-600 bg-gray-100'
  }
} 