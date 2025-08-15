// main.go
package main

import (
	"fmt"
	"log"
	"net/http"
)

func handler(w http.ResponseWriter, r *http.Request) {
	fmt.Fprintf(w, "Hi from k8s! I'm running on Go!")
}

func main() {
	http.HandleFunc("/", handler)
	log.Println("Server started on port 8080...")
	log.Fatal(http.ListenAndServe(":8080", nil))
}