// src/types.ts
export interface Job {
  id: number;
  user_id?: number;
  title: string;
  company: string;
  description: string;
  location: string;
  job_type: string;
  modality: string;
  created_at?: string;
  external?: boolean;
}
