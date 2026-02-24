import { useEffect, useState } from 'react'
import './index.css'

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:5000'

function App() {
  const [exercises, setExercises] = useState([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState(null)

  const fetchExercises = async (signal) => {
    try {
      const response = await fetch(`${API_URL}/exercises`, { signal })
      if (!response.ok) throw new Error(`HTTP ${response.status}`)
      const data = await response.json()
      setExercises(data)
    } catch (err) {
      if (err.name === 'AbortError') return
      console.error('Retrieving exercises failed:', err)
      setError('Impossibile caricare gli esercizi. Controlla che il server sia attivo.')
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    const controller = new AbortController()
    fetchExercises(controller.signal)
    return () => controller.abort()
  }, [])

  return (
    <div className="min-h-screen bg-gray-50">
      <div className="max-w-2xl mx-auto px-4 py-12">

        <h1 className="text-3xl font-bold text-blue-600 mb-1">SudoLift</h1>
        <p className="text-gray-500 mb-8">I tuoi progressi in palestra</p>

        <hr className="border-gray-200 mb-8" />

        {loading ? (
          <p className="text-gray-400 text-sm">Caricamento esercizi...</p>
        ) : error ? (
          <div className="bg-red-50 border border-red-200 text-red-700 rounded-lg px-4 py-3 text-sm">
            ⚠️ {error}
          </div>
        ) : (
          <div className="flex flex-col gap-4">
            {exercises.map((ex) => (
              <div
                key={ex.id}
                className="bg-white border border-gray-200 rounded-xl p-5 shadow-sm hover:shadow-md transition-shadow"
              >
                <div className="flex items-center justify-between mb-2">
                  <h3 className="font-semibold text-gray-800 text-lg">{ex.name}</h3>
                  <span className="text-xs bg-blue-100 text-blue-700 px-2 py-1 rounded-full">
                    {ex.muscle_group}
                  </span>
                </div>
                <p className="text-gray-500 text-sm">{ex.description}</p>
              </div>
            ))}
          </div>
        )}

      </div>
    </div>
  )
}

export default App