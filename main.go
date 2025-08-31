package main

import (
	"github.com/gin-gonic/gin"
	"github.com/gin-gonic/contrib/static"
	"net/http"
)

func main() {
	r := gin.Default()

	r.LoadHTMLGlob("templates/*") // load templates
	r.Use(static.Serve("/", static.LocalFile("static", false))) // serve static assets

	r.GET("/", func(c *gin.Context) {
		c.HTML(http.StatusOK, "index.html", gin.H{})
	})

	r.Run(":8080")
}
