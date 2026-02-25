import './index.css'
import { useEffect, useState } from 'react'
import { Button } from "@/components/ui/button"
import { Card, CardHeader, CardTitle, CardContent, CardFooter } from "@/components/ui/card"

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:5000'

function App() {
  const [exercises, setExercises] = useState([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState(null)

  const fetchExercises = async (signal) => {
    try {
      const response = await fetch(`${API_URL}/muscle`, { signal })
      if (!response.ok) throw new Error(`HTTP ${response.status}`)
      const data = await response.json()
      setExercises(data)
    } catch (err) {
      if (err.name === 'AbortError') return
      console.error('Retrieving exercises failed:', err)
      setError('Failed to load exercises. Please ensure the server is running.')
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
    <div className="min-h-screen bg-zinc-900 text-zinc-100">
      <div className="max-w-3xl mx-auto px-4 py-12">
        <header className="mb-8">
          <h1 className="text-4xl font-extrabold tracking-tight text-white mb-2">
            SudoLift
          </h1>
          <p className="text-zinc-400">Your intelligent workout journal</p>
        </header>

        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          {loading ? (
            <p className="text-zinc-500 animate-pulse">Loading exercises...</p>
          ) : error ? (
            <div className="col-span-full bg-red-900/20 border border-red-900 text-red-400 p-4 rounded-lg">
              {error}
            </div>
          ) : (
            exercises.map((ex) => (
              <Card key={ex.id} className="bg-zinc-800 border-zinc-700 hover:border-blue-500/50 transition-all duration-300">
                <CardHeader className="pb-2">
                  <div className="flex justify-between items-start">
                    <CardTitle className="text-xl text-white">{ex.name}</CardTitle>
                    <span className="text-[10px] uppercase font-bold tracking-widest bg-blue-500/10 text-blue-400 px-2 py-1 rounded border border-blue-500/20">
                      {ex.muscle_group}
                    </span>
                  </div>
                </CardHeader>
                <CardContent>
                  <p className="text-sm text-zinc-400 line-clamp-2 italic">
                    {ex.description || "No description available."}
                  </p>
                </CardContent>
                <CardFooter>
                  <Button variant="secondary" className="w-full bg-zinc-800 hover:bg-zinc-700 text-zinc-100 border border-zinc-700">
                    View Details
                  </Button>
                </CardFooter>
              </Card>
            ))
          )}
        </div>
      </div>
    </div>
  )
}

export default App