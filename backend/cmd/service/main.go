package main

import (
	"fmt"
	"net/http"

	"github.com/go-chi/chi/v5"
	"github.com/go-chi/chi/v5/middleware"
)

func main() {
	router := chi.NewRouter()
	router.Use(middleware.Heartbeat("/ping"))

	router.Get("/api/v1/notifications", func(w http.ResponseWriter, r *http.Request) {
		w.Write([]byte("Notifications"))
	})

	router.Get("/api/v1/notifications/{id}", func(w http.ResponseWriter, r *http.Request) {
		id := chi.URLParam(r, "id")
		w.Write([]byte(fmt.Sprintf("Notification with id %s", id)))
	})

	fmt.Println("Server is running on port 3002")
	err := http.ListenAndServe(":3002", router)
	if err != nil {
		panic(err)
	}
}
