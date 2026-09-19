import { getSupabase, isSupabaseConfigured } from './supabase'

const LEADERBOARD_KEY = 'dm-quiz-leaderboard-v1'
const LEADERBOARD_TTL = 60 * 1000 // cache singkat 60 detik

export async function fetchQuestions() {
  if (!isSupabaseConfigured) throw new Error('supabase-not-configured')
  const supabase = await getSupabase()
  const { data, error } = await supabase
    .from('questions')
    .select('text, answers, correct_answer_index, explanation, image_url, order')
    .order('order', { ascending: true })
  if (error) throw error
  return (data ?? []).map((row) => ({
    text: row.text,
    answers: Array.isArray(row.answers) ? row.answers : [],
    correctAnswerIndex: row.correct_answer_index,
    explanation: row.explanation ?? '',
    image: row.image_url ?? '',
  }))
}

export async function submitScore({ username, score, correctCount, wrongCount, total }) {
  if (!isSupabaseConfigured) return { skipped: true }
  const supabase = await getSupabase()
  const { data, error } = await supabase
    .from('scores')
    .insert({
      username: username.slice(0, 50),
      score,
      correct_count: correctCount,
      wrong_count: wrongCount,
      total,
    })
    .select('id')
    .single()
  if (error) throw error
  return data
}

export async function fetchLeaderboard(limit = 10, { force = false } = {}) {
  if (!isSupabaseConfigured) return { rows: [], source: 'disabled' }
  try {
    const cached = JSON.parse(localStorage.getItem(LEADERBOARD_KEY) ?? 'null')
    if (!force && cached && Date.now() - cached.at < LEADERBOARD_TTL) {
      return { rows: cached.rows, source: 'cache' }
    }
  } catch {
    // abaikan cache rusak
  }
  const supabase = await getSupabase()
  const { data, error } = await supabase
    .from('scores')
    .select('id, username, score, correct_count, created_at')
    .order('score', { ascending: false })
    .order('created_at', { ascending: true })
    .limit(limit)
  if (error) throw error
  const rows = data ?? []
  try {
    localStorage.setItem(LEADERBOARD_KEY, JSON.stringify({ at: Date.now(), rows }))
  } catch {
    // penyimpanan penuh / privat — leaderboard tetap tampil tanpa cache
  }
  return { rows, source: 'live' }
}
